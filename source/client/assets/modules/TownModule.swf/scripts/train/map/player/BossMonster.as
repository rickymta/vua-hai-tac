package train.map.player
{
   import flash.geom.Point;
   import train.SceneVars;
   
   public class BossMonster extends OthRole
   {
      
      public function BossMonster()
      {
         super();
      }
      
      override public function mouseClickHandler() : void
      {
         var _loc1_:Point = new Point();
         _loc1_.x = this.tx;
         _loc1_.y = this.ty;
         SceneVars.control.goCheck(_loc1_);
         SceneVars.me.heroWalk(_loc1_.x,_loc1_.y);
      }
   }
}

