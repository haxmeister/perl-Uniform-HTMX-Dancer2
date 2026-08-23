use strict;
use warnings;
use Test::More;
use Plack::Test;
use HTTP::Request::Common;

{
    package TestApp;
    use Dancer2;
    use Uniform::HTMX::Dancer2;

    get '/test' => sub {
        if (is_htmx) {
            my $target = htmx->target || 'none';
            my $prompt = htmx->prompt || 'none';

            htmx->retarget('#output-div');
            htmx->trigger('itemSaved', { id => 101 });

            return "HTMX Request: target=$target, prompt=$prompt";
        }
        return "Standard Request";
    };

    post '/redirect' => sub {
        htmx->redirect('/dashboard');
        return "Redirecting";
    };

    get '/refresh' => sub {
        htmx->refresh;
        return "Refreshing";
    };
}

my $app  = TestApp->to_app;
my $test = Plack::Test->create($app);

subtest 'Standard Non-HTMX Request' => sub {
    my $res = $test->request(GET '/test');
    is $res->code, 200, 'HTTP status 200';
    is $res->content, 'Standard Request', 'Executes non-HTMX code path';
    ok !$res->header('HX-Retarget'), 'No HX-Retarget header returned';
};

subtest 'HTMX Request & Header Mutation' => sub {
    my $req = GET '/test',
    'HX-Request' => 'true',
    'HX-Target'  => '#card',
    'HX-Prompt'  => 'user_input';

    my $res = $test->request($req);
    is $res->code, 200, 'HTTP status 200';
    is $res->content, 'HTMX Request: target=#card, prompt=user_input', 'Reads request headers correctly';
    is $res->header('HX-Retarget'), '#output-div', 'Sets HX-Retarget header';
    ok $res->header('HX-Trigger'), 'Sets HX-Trigger header';
};

subtest 'HTMX Navigation Headers' => sub {
    my $res1 = $test->request(POST '/redirect');
    is $res1->header('HX-Redirect'), '/dashboard', 'Sets HX-Redirect header';

    my $res2 = $test->request(GET '/refresh');
    is $res2->header('HX-Refresh'), 'true', 'Sets HX-Refresh header';
};

done_testing();
