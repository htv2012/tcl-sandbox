    package require tdom

    # Extracts the test cases from a block of XML text and returns those
    # test cases in a `dict` format. For example:
    #   { tc1 {tc1_arg1 tc2_arg2} tc2 {tc2_arg1 tc2_arg2} }
    proc getTestCases {xmlText} {

        # Get a list of <Testcase> nodes that have attribute tc_name
        set doc [dom parse $xmlText]
        set tcNodes [$doc selectNodes /Testcases/Testcase\[@tc_name\]]

        # For each <Testcase> node, get the tc_name attribute, then get the
        # arguments.
        set cases [dict create]
        foreach tcNode $tcNodes {
            set tcName [$tcNode @tc_name]
            set arguments {}
            foreach argNode [$tcNode selectNodes Parameters/Input_Arguments] {
                lappend arguments [$argNode text]
            }
            dict append cases $tcName $arguments
        }

        $doc delete
        return $cases
    }

    #
    # Main
    #

    # Retrieve the XML text from a file
    set f [open testcases.xml]
    set xmlText [read $f]
    close $f

    # Retrieve the test cases and display them
    set testCases [getTestCases $xmlText]
    dict for {tcName argList} $testCases {
        puts "$tcName: $argList"
    }

