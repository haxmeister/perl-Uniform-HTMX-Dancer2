package Uniform::HTMX::Dancer2;

use strict;
use warnings;
use Dancer2::Plugin;
use Uniform::HTMX;

our $VERSION = '1.00';

# Single main accessor matching $c->htmx (Mojo) / $env->{'uniform.htmx'} (PSGI)
register htmx => sub {
    my $dsl = shift;
    my $app = $dsl->app;

    return Uniform::HTMX->new(
        request  => sub { $app->request->header($_[0]) },
        response => sub { $app->response->header($_[0] => $_[1]) },
    );
};

# Quick boolean convenience helper
register is_htmx => sub {
    my $dsl = shift;
    return $dsl->htmx->is_htmx;
};

register_plugin;

1;

__END__

=head1 NAME

Uniform::HTMX::Dancer2 - HTMX integration for Dancer2 applications

=head1 SYNOPSIS

    use Dancer2;
    use Uniform::HTMX::Dancer2;

    get '/items' => sub {
        if (is_htmx) {
            htmx->retarget('#item-list');
            htmx->trigger('itemsLoaded', { count => 10 });
            return template 'partials/items' => {}, { layout => undef };
        }

        return template 'full_page';
    };

    post '/submit' => sub {
        # Perform update...
        htmx->redirect('/dashboard');
        return '';
    };

=head1 DESCRIPTION

C<Uniform::HTMX::Dancer2> integrates the L<Uniform::HTMX> engine into Dancer2 applications. It exposes lightweight DSL keywords to inspect incoming HTMX requests and manipulate response headers seamlessly within route handlers.

=head1 DSL KEYWORDS

=head2 htmx

    my $htmx = htmx;

Returns an instance of L<Uniform::HTMX> bound to the current request and response context. All standard C<Uniform::HTMX> methods can be called directly on this object:

    htmx->target;                     # Get HX-Target header
    htmx->trigger('event', \%data);   # Set HX-Trigger header
    htmx->retarget('#selector');     # Set HX-Retarget header
    htmx->redirect('/url');           # Set HX-Redirect header
    htmx->refresh;                    # Set HX-Refresh header

=head2 is_htmx

    if (is_htmx) { ... }

Convenience boolean helper that returns true (C<1>) if the current request was initiated by HTMX (i.e., C<HX-Request> header is present and true), and false (C<0>) otherwise.

Equivalent to calling:

    htmx->is_htmx;

=head1 SEE ALSO

=over 4

=item * L<Uniform::HTMX>

=item * L<Dancer2::Plugin>

=item * L<https://htmx.org/reference/#request_headers>

=back

=head1 AUTHOR

Haxmeister C<< <cpan@haxmeister.org> >>

=head1 LICENSE AND COPYRIGHT

Copyright 2026 Haxmeister.

This library is free software; you can redistribute it and/or modify it under the same terms as Perl itself.

=cut
