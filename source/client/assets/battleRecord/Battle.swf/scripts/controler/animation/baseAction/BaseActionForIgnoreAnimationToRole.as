package controler.animation.baseAction
{
   import battleConfig.BattleConfiger;
   import display.RenderManager;
   import flash.events.Event;
   import flash.geom.Point;
   import model.PlayerListModel;
   import model.PlayerModel;
   
   public final class BaseActionForIgnoreAnimationToRole extends BaseActionForPlayAnimationRelateToRolePotion implements IIgnorable
   {
      
      public function BaseActionForIgnoreAnimationToRole(param1:uint, param2:String, param3:uint = 2, param4:Point = null)
      {
         super(param1,param2,param3,param4);
      }
      
      override public function start() : void
      {
         super.start();
         var _loc1_:PlayerModel = PlayerListModel.instance.indexPlayer(this.id);
         if(BattleConfiger.showAnimation && animationName != null && animationName != "" && Boolean(_loc1_))
         {
            RenderManager.instance.removeFromRenderList(this);
            RenderManager.instance.addToIgnorAbleList(this);
         }
      }
      
      override protected function onAnimationEnd(param1:Event) : void
      {
         this.dispose();
         super.onAnimationEnd(param1);
      }
   }
}

