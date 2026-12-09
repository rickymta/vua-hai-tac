package controler.animation.baseAction
{
   import display.AbBaseRenderItem;
   import display.RenderManager;
   import flash.geom.Point;
   import model.PlayerListModel;
   import model.PlayerModel;
   import sourceManager.SourceManager;
   import util.TransFormToolOfBattleNineGrid;
   
   public class BaseActionForShowStand extends BaseAction implements IRoleStandAction
   {
      
      private var _animationName:String;
      
      private var _animation:AbBaseRenderItem;
      
      private var _startPoint:Point;
      
      private var _uid:uint;
      
      private var _show:Boolean;
      
      public function BaseActionForShowStand(param1:String, param2:Point, param3:uint)
      {
         super();
         var _loc4_:PlayerModel = PlayerListModel.instance.indexPlayer(param3);
         if(_loc4_)
         {
            this._animationName = SourceManager.instance.getRoleActionName(param1,_loc4_.playerUI.roleType);
            this._startPoint = param2;
            this._uid = param3;
         }
      }
      
      public function show() : void
      {
         if(Boolean(this._animation) && this._animation.visible == false)
         {
            this._animation.visible = true;
         }
      }
      
      public function hide() : void
      {
         if(Boolean(this._animation) && this._animation.visible == true)
         {
            this._animation.visible = false;
         }
      }
      
      override public function start() : void
      {
         this._show = true;
         var _loc1_:PlayerModel = PlayerListModel.instance.indexPlayer(this._uid);
         this._animation = SourceManager.instance.getRenderItem(this._animationName);
         if(Boolean(_loc1_) && Boolean(_loc1_.playerUI))
         {
            this._startPoint.x = _loc1_.playerUI.currentPosition.x;
            this._startPoint.y = _loc1_.playerUI.currentPosition.y;
            if(Boolean(_loc1_) && _loc1_.postion.needFlop)
            {
               TransFormToolOfBattleNineGrid.flop(this._animation);
               this._animation.flop = true;
            }
            this._animation.x = this._startPoint.x;
            this._animation.y = this._startPoint.y;
            if(this.yIndex >= 0)
            {
               refreshDeep();
               if(SourceManager.instance.warLayer.numChildren - 1 >= _loc1_.playerUI.position.deepStart)
               {
                  SourceManager.instance.warLayer.addChildAt(this._animation,_loc1_.playerUI.position.deepStart);
               }
               else
               {
                  SourceManager.instance.warLayer.addChild(this._animation);
                  _animationDeep = 0;
               }
            }
            else
            {
               SourceManager.instance.warLayer.addChild(this._animation);
            }
            RenderManager.instance.checkRoleStandAction(this._uid);
            RenderManager.instance.addToRenderList(this);
         }
         this.dispatchCompleteEvent();
      }
      
      public function get uid() : uint
      {
         return this._uid;
      }
      
      override public function upDate() : void
      {
         if(this._animation)
         {
            this._animation.upDate();
         }
      }
      
      override public function get animationDeep() : uint
      {
         if(Boolean(this._animation) && Boolean(this._animation.parent))
         {
            return this._animation.parent.getChildIndex(this._animation);
         }
         return this._animationDeep;
      }
      
      override public function dispose() : void
      {
         RenderManager.instance.removeFromRenderList(this);
         if(this._animation)
         {
            this._animation.parent && this._animation.parent.removeChild(this._animation);
            this._animation = null;
         }
         super.dispose();
      }
   }
}

