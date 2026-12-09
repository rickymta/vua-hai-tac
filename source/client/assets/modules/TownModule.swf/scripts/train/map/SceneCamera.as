package train.map
{
   import mmo.Core;
   import train.SceneVars;
   
   public class SceneCamera
   {
      
      public static var isMoving:Boolean;
      
      public function SceneCamera()
      {
         super();
      }
      
      public function nowInitPosition() : void
      {
         SceneVars.scene.x = Core.absX - SceneVars.me.x >> 0;
         SceneVars.scene.y = Core.absY - SceneVars.me.y >> 0;
         SceneVars.scene.x > 0 && (SceneVars.scene.x = 0);
         SceneVars.scene.y > 0 && (SceneVars.scene.y = 0);
         if(SceneVars.scene.x < Core.stgW - SceneVars.scene.mapWidth)
         {
            SceneVars.scene.x = Core.stgW - SceneVars.scene.mapWidth;
         }
         if(SceneVars.scene.y < Core.stgH - SceneVars.scene.mapHeight)
         {
            SceneVars.scene.y = Core.stgH - SceneVars.scene.mapHeight;
         }
      }
      
      public function stageResize() : void
      {
         Core.absX = Core.stgW >> 1;
         Core.absY = Core.stgH >> 1;
         isMoving = true;
         this.run();
      }
      
      public function run() : void
      {
         if(!isMoving)
         {
            return;
         }
         isMoving = false;
         var _loc1_:Number = SceneVars.me.x >> 0;
         var _loc2_:Number = SceneVars.me.y >> 0;
         var _loc3_:Number = Core.absX - _loc1_;
         var _loc4_:Number = Core.absY - _loc2_;
         var _loc5_:int = Core.stgW - SceneVars.scene.mapWidth;
         var _loc6_:int = Core.stgH - SceneVars.scene.mapHeight;
         if(_loc3_ > 0)
         {
            _loc3_ = 0;
         }
         else
         {
            _loc3_ = _loc5_;
            _loc3_ < _loc5_ && (_loc3_);
         }
         if(_loc4_ > 0)
         {
            _loc4_ = 0;
         }
         else
         {
            _loc4_ = _loc6_;
            _loc4_ < _loc6_ && (_loc4_);
         }
         _loc3_ != SceneVars.scene.x && (SceneVars.scene.x = _loc3_);
         _loc4_ != SceneVars.scene.y && (SceneVars.scene.y = _loc4_);
         SceneVars.scene.updateBgPos();
      }
   }
}

