package
{
   import flash.display.BitmapData;
   
   [Embed(source="/_assets/2_bookItem.png")]
   public dynamic class bookItem extends BitmapData
   {
      
      public function bookItem(param1:int = 33, param2:int = 35)
      {
         super(param1,param2);
      }
   }
}

