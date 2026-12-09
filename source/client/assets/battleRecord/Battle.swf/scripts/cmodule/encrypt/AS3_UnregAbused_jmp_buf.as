package cmodule.encrypt
{
   function AS3_UnregAbused_jmp_buf(param1:int) : void
   {
      cmodule.encrypt.log(4,"unregAbused: " + param1);
      cmodule.encrypt.log(1,"Can\'t UnregAbused -- abuse support disabled");
   }
}

