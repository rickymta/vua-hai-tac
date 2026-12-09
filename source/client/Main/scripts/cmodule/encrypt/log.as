package cmodule.encrypt
{
   public function log(param1:int, param2:String) : void
   {
      if(param1 < cmodule.encrypt.glogLvl)
      {
         trace(param2);
      }
   }
}

