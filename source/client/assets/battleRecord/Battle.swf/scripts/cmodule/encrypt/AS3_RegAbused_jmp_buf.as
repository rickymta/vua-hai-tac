package cmodule.encrypt
{
   function AS3_RegAbused_jmp_buf(param1:int) : void
   {
      cmodule.encrypt.log(4,"regAbused: " + param1);
      cmodule.encrypt.log(1,"Can\'t RegAbused -- abuse support disabled");
   }
}

