use strict;
use warnings;
use ExtUtils::MakeMaker;

WriteMakefile(
    NAME             => 'Uniform::Example',
    AUTHOR           => 'Your Name <you@cpan.org>',
    VERSION_FROM     => 'lib/Uniform/HTMX/Example.pm',
    ABSTRACT_FROM    => 'lib/Uniform/HTMX/Example.pm',
    LICENSE          => 'perl_5',
    MIN_PERL_VERSION => '5.020',
    CONFIGURE_REQUIRES => {
        'ExtUtils::MakeMaker' => '0',
    },
    TEST_REQUIRES => {
        'Test::More' => '0.98',
    },
    PREREQ_PM => {
        'parent' => '0',
    },
    META_MERGE => {
        'meta-spec' => { version => 2 },
        resources   => {
            repository => {
                type => 'git',
                url  => 'https://github.com/your-org/perl-Uniform-HTMX-Example.git',
                web  => 'https://github.com/your-org/perl-Uniform-HTMX-Example',
            },
            bugtracker => {
                web => 'https://github.com/your-org/perl-Uniform-HTMX-Example/issues',
            },
        },
    },
    dist  => { COMPRESS => 'gzip -9f', SUFFIX => 'gz', },
    clean => { FILES => 'Uniform-HTMX-Example-*' },
);
