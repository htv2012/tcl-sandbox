#!/usr/bin/env tclsh
# http://stackoverflow.com/questions/22685619/how-to-pass-itcl-object-of-one-class-to-object-of-another-class-and-use-the-func

package require Itcl

namespace eval ::NodeTypes {}

itcl::class ::NodeTypes::NodeType1 {
  private variable activeChannels 0
  method addChannels {numChannels} {
      #set active channels
      set activeChannels $numChannels
  }   
      method getActiveChannels {} {
        # return number of channels being used in the NodeType1 object
        return $activeChannels
      }
}

itcl::class ::NodeTypes::NodeType2 {
  private variable activeChannels 0

  method addChannels {numChannels} {
      #set active channels
      set activeChannels $numChannels
  }
  method getActiveChannels {} {
      # return number of channels being used in the NodeType2 object
      return $activeChannels
  }
}

::NodeTypes::NodeType2 NodeType2Object2

itcl::class ::NodeTypes:NetworkCollector {
  public proc getTotalUsedChannels {Node1 Node2} {
      puts "getTotalUsedChannels"
      puts "Nodes: >$Node1<, >$Node2<"
      # return
      set Node1Channels [$Node1 getActiveChannels] 
      set Node2Channels [$Node2 getActiveChannels] 
      set totalActiveChannels [expr {$Node1Channels + $Node2Channels}]
      puts "Total active channels are $totalActiveChannels"
  }   
}

#creating objects
::NodeTypes::NodeType1 NodeType1Object
::NodeTypes::NodeType2 NodeType2Object

#adding channels to nodes
NodeType1Object addChannels 5 
NodeType2Object addChannels 10

#calculating total active channels
::NodeTypes:NetworkCollector::getTotalUsedChannels NodeType1Object NodeType2Object
