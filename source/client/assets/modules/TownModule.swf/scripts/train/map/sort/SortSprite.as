package train.map.sort
{
   import flash.display.Sprite;
   import train.SceneVars;
   
   public class SortSprite extends Sprite
   {
      
      public var tx:int;
      
      public var ty:int;
      
      public var inx:int;
      
      public var showInx:int = 10;
      
      public function SortSprite()
      {
         super();
         this.mouseEnabled = false;
      }
      
      protected function depthChange() : void
      {
         this.inx = this.ty * 100 + this.showInx;
         SceneVars.scene.addDepthChange(this);
      }
      
      public function resetTilePos(param1:int, param2:int) : void
      {
         this.tx = param1;
         this.ty = param2;
         this.depthChange();
      }
   }
}

