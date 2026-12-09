package controler.animation.baseAction
{
   import battleConfig.BattleConfiger;
   import display.AbBaseRenderItem;
   import display.RenderManager;
   import flash.events.Event;
   import flash.geom.Point;
   import mmo.ui.control.UISprite;
   import model.PlayerListModel;
   import model.PlayerModel;
   import sourceManager.SourceManager;
   import util.DisplayHelper;
   
   public class BaseActionForPlayAnimationRelateToRolePotion extends BaseAction
   {
      
      protected var animation:AbBaseRenderItem;
      
      protected var animationName:String;
      
      protected var id:uint;
      
      protected var addPosition:uint;
      
      protected var fixPostion:Point;
      
      private var _container:UISprite;
      
      public var autoFlop:Boolean = true;
      
      public function BaseActionForPlayAnimationRelateToRolePotion(param1:uint, param2:String, param3:uint = 2, param4:Point = null, param5:UISprite = null)
      {
         super();
         this.animationName = param2;
         this.id = param1;
         this.addPosition = param3;
         this.fixPostion = param4;
         this._container = param5 ? param5 : SourceManager.instance.animationCanvas;
      }
      
      override public function start() : void
      {
         var _loc2_:Point = null;
         var _loc1_:PlayerModel = PlayerListModel.instance.indexPlayer(this.id);
         if(Boolean(this.animationName != null && this.animationName != "" && _loc1_ && SourceManager.instance.hasDefine(this.animationName)) && Boolean(_loc1_.playerUI) && Boolean(_loc1_.playerUI.parent))
         {
            _loc2_ = _loc1_.playerUI.currentPosition.clone();
            this.animation = SourceManager.instance.getRenderItem(this.animationName);
            this.animation.loop = false;
            this.animation.addEventListener(this.animation.EVENT_END,this.onAnimationEnd);
            this.animation.addEventListener(this.animation.EVENT_PRE_END,this.onAnimationPreEnd);
            if(_loc1_.teamid == 1 && this.autoFlop)
            {
               DisplayHelper.flopAto_1(this.animation);
            }
            else
            {
               DisplayHelper.flopAto1(this.animation);
            }
            if(this._container)
            {
               if(this.addPosition == 1)
               {
                  this.animation.x = _loc2_.x + _loc1_.playerUI.headPoint.x;
                  this.animation.y = _loc2_.y + _loc1_.playerUI.headPoint.y;
               }
               else if(this.addPosition == 2)
               {
                  this.animation.x = _loc2_.x + _loc1_.playerUI.heartPoint.x;
                  this.animation.y = _loc2_.y + _loc1_.playerUI.heartPoint.y;
               }
               else if(this.addPosition == 3)
               {
                  this.animation.x = _loc2_.x;
                  this.animation.y = _loc2_.y;
               }
               if(this.fixPostion != null)
               {
                  this.animation.x += this.fixPostion.x;
                  this.animation.y += this.fixPostion.y;
               }
            }
            if(BattleConfiger.showAnimation)
            {
               if(this.deepStart > -1)
               {
                  refreshDeep();
                  if(this._container.numChildren - 1 >= this._animationDeep)
                  {
                     this._container.addChildAt(this.animation,this._animationDeep);
                  }
                  else
                  {
                     this._container.addChild(this.animation);
                  }
               }
               else
               {
                  this._container.addChild(this.animation);
               }
            }
            RenderManager.instance.addToRenderList(this);
         }
         else if(RenderManager.frameAdv)
         {
            RenderManager.frameAdv.delayedCall(1,this.onDelayEnd);
         }
         else
         {
            this.onDelayEnd();
         }
      }
      
      private function onDelayEnd() : void
      {
         this.dispatchPreCompleteEvent();
         this.dispatchCompleteEvent();
      }
      
      protected function onAnimationPreEnd(param1:Event) : void
      {
         param1.stopImmediatePropagation();
         this.animation.removeEventListener(this.animation.EVENT_PRE_END,this.onAnimationEnd);
         this.dispatchPreCompleteEvent();
      }
      
      protected function onAnimationEnd(param1:Event) : void
      {
         param1.stopImmediatePropagation();
         RenderManager.instance.removeFromRenderList(this);
         if(this.animation)
         {
            DisplayHelper.removeFromStage(this.animation);
            this.animation.removeEventListener(this.animation.EVENT_END,this.onAnimationEnd);
            this.animation.removeEventListener(this.animation.EVENT_PRE_END,this.onAnimationEnd);
         }
         this.dispatchCompleteEvent();
      }
      
      override public function upDate() : void
      {
         this.animation && this.animation.upDate();
      }
      
      override public function dispose() : void
      {
         if(this.animation)
         {
            this.animation.removeEventListener(this.animation.EVENT_END,this.onAnimationEnd);
            this.animation.removeEventListener(this.animation.EVENT_PRE_END,this.onAnimationEnd);
            if(Boolean(this.animation) && Boolean(this.animation.parent))
            {
               this.animation.parent.removeChild(this.animation);
            }
            if(RenderManager.instance.hasRenderItem(this))
            {
               RenderManager.instance.removeFromRenderList(this);
            }
            this.animation.dispose();
            this.animation = null;
         }
         super.dispose();
      }
   }
}

