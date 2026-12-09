package controler.animation.baseAction
{
   import display.RenderManager;
   import flash.display.DisplayObjectContainer;
   import flash.geom.Point;
   import model.PlayerListModel;
   import model.PlayerModel;
   import sourceManager.SourceManager;
   import util.DisplayHelper;
   
   public final class BaseActionForRoleAnimation extends BaseActionForPlayAnimation
   {
      
      private var _uid:uint;
      
      public function BaseActionForRoleAnimation(param1:String, param2:DisplayObjectContainer, param3:Point, param4:uint, param5:Boolean = false)
      {
         var _loc6_:PlayerModel = PlayerListModel.instance.indexPlayer(param4);
         param1 = SourceManager.instance.getRoleActionName(param1,_loc6_.playerUI.roleType);
         this._uid = param4;
         super(param1,param2,param3,param5);
      }
      
      override public function start() : void
      {
         this.container = SourceManager.instance.warLayer;
         super.start();
      }
      
      override protected function refreshDeep() : void
      {
         if(Boolean(this.container) && this.container.numChildren > this._animationDeep + 1)
         {
            this._animationDeep = this.container.numChildren;
         }
         if(this._animationDeep > 0)
         {
            return;
         }
         var _loc1_:PlayerModel = PlayerListModel.instance.indexPlayer(this._uid);
         if(Boolean(_loc1_ && _loc1_.playerUI) && Boolean(_loc1_.playerUI.position) && Boolean(this.container))
         {
            if(_loc1_.playerUI.parent != null)
            {
               this._animationDeep = _loc1_.playerUI.parent.getChildIndex(_loc1_.playerUI) + 1;
            }
            else if(Math.abs(_loc1_.playerUI.x - _loc1_.playerUI.currentPosition.x) < 1.1 || Math.abs(_loc1_.playerUI.y - _loc1_.playerUI.currentPosition.y) < 1.1)
            {
               if(this.container.numChildren - 1 >= _loc1_.playerUI.position.deepStart)
               {
                  this._animationDeep = _loc1_.playerUI.position.deepStart;
               }
            }
            else
            {
               super.refreshDeep();
            }
         }
         else
         {
            super.refreshDeep();
         }
      }
      
      public function show() : void
      {
         if(Boolean(this.animation) && !this.animation.visible)
         {
            this.animation.visible = true;
         }
      }
      
      public function hide() : void
      {
         if(Boolean(this.animation) && Boolean(this.animation.visible))
         {
            this.animation.visible = false;
         }
      }
      
      override public function stop() : void
      {
         DisplayHelper.removeFromStage(animation);
         RenderManager.instance.removeFromRenderList(this);
      }
      
      override protected function get showAnimation() : Boolean
      {
         return true;
      }
   }
}

