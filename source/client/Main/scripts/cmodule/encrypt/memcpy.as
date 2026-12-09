package cmodule.encrypt
{
   public function memcpy(param1:int, param2:int, param3:int) : int
   {
      if(param3)
      {
         cmodule.encrypt.gstate.ds.position = param1;
         cmodule.encrypt.gstate.ds.writeBytes(cmodule.encrypt.gstate.ds,param2,param3);
      }
      return param1;
   }
}

