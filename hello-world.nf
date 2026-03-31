#!/usr/bin/env nextflow

/* 
 * Use echo to print "Hello World" to a file
 */

 params.input = "Hello World"

 process say_hello {
    input:
    val greeting

    output: 
    path 'output.txt'

    script:
    """ 
    echo '${greeting}' > output.txt
    """
 }

workflow {
    main:
    say_hello(params.input)

    publish:
    first_output = say_hello.out
}

output {
    first_output {
        path 'hello_world'
        mode 'copy'
    }
}