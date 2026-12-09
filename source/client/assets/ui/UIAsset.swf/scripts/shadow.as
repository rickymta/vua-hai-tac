package
{
   import flash.display.BitmapData;
   
   [Embed(source="/_assets/224_shadow.png")]
   public dynamic class shadow extends BitmapData
   {
      
      public function shadow(param1:int = 100, param2:int = 27)
      {
         super(param1,param2);
      }
   }
}

