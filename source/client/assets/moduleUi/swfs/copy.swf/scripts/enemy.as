package
{
   import flash.display.BitmapData;
   
   [Embed(source="/_assets/18_enemy.png")]
   public dynamic class enemy extends BitmapData
   {
      
      public function enemy(param1:int = 40, param2:int = 22)
      {
         super(param1,param2);
      }
   }
}

