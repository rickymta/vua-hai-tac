package
{
   import flash.display.BitmapData;
   
   [Embed(source="/_assets/2_stock.png")]
   public dynamic class stock extends BitmapData
   {
      
      public function stock(param1:int = 91, param2:int = 45)
      {
         super(param1,param2);
      }
   }
}

