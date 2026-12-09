package controler.animation.baseAction
{
   import battleConfig.BattleConfiger;
   import display.AbBaseRenderItem;
   import display.RenderManager;
   import flash.display.DisplayObjectContainer;
   import flash.events.Event;
   import flash.geom.Point;
   import sourceManager.SourceManager;
   import util.DisplayHelper;
   
   public class BaseActionForPlayAnimation extends BaseAction
   {
      
      protected var container:DisplayObjectContainer;
      
      protected var animation:AbBaseRenderItem;
      
      protected var animationName:String;
      
      protected var startPoint:Point;
      
      protected var _reverse:Boolean;
      
      private var _disposed:Boolean;
      
      public function BaseActionForPlayAnimation(param1:String, param2:DisplayObjectContainer, param3:Point, param4:Boolean = false)
      {
         super();
         this.animationName = param1;
         this.container = param2;
         this.startPoint = param3;
         this._reverse = param4;
         if(this.container == null)
         {
            throw new Error("BaseActionForPlayAnimation->container 传入了空对象::bug id : 2012-3-28 15:10:03");
         }
      }
      
      override public function start() : void
      {
         var _loc1_:Boolean = false;
         if(Boolean(this.showAnimation) && Boolean(this.container) && this.animationName != null)
         {
            if(this.animationName != null && this.animationName != "" && SourceManager.instance.hasDefine(this.animationName))
            {
               if(this.animation == null)
               {
                  this.animation = SourceManager.instance.getRenderItem(this.animationName);
               }
               else
               {
                  this.animation.resetAnimation();
               }
               this.animation.loop = false;
               this.animation.addEventListener(this.animation.EVENT_END,this.onAnimationEnd);
               this.animation.addEventListener(this.animation.EVENT_PRE_END,this.onAnimationPreEnd);
               if(this._reverse)
               {
                  DisplayHelper.flopAto_1(this.animation);
               }
               this.animation.x = this.startPoint.x;
               this.animation.y = this.startPoint.y;
               if(this.animation.parent == null)
               {
                  if(this.container.numChildren > this._animationDeep + 1)
                  {
                     this.container.addChildAt(this.animation,this._animationDeep + 1);
                  }
                  else
                  {
                     this.container.addChild(this.animation);
                  }
               }
               RenderManager.instance.addToRenderList(this);
            }
            else
            {
               this.dispatchCompleteEvent();
            }
         }
         else
         {
            _loc1_ = BattleConfiger.getInstance().indexAnimationPreEndFrame(this.animationName) > 1;
            if(_loc1_)
            {
               this.dispatchPreCompleteEvent();
            }
            this.dispatchCompleteEvent();
         }
      }
      
      override public function get animationDeep() : uint
      {
         if(Boolean(this.animation) && Boolean(this.animation.parent))
         {
            return this.animation.parent.getChildIndex(this.animation);
         }
         return this._animationDeep;
      }
      
      override public function upDate() : void
      {
         if(!this._disposed)
         {
            this.animation && this.animation.upDate();
         }
         else
         {
            RenderManager.instance.removeFromRenderList(this);
         }
      }
      
      override public function dispose() : void
      {
         this._disposed = true;
         RenderManager.instance.removeFromRenderList(this);
         if(this.animation)
         {
            if(this.animation.parent)
            {
               this.animation.parent.removeChild(this.animation);
            }
            this.animation.dispose();
            this.animation = null;
         }
         this.container = null;
         super.dispose();
      }
      
      protected function onAnimationEnd(param1:Event) : void
      {
         param1.stopImmediatePropagation();
         RenderManager.instance.removeFromRenderList(this);
         if(this.animation)
         {
            DisplayHelper.removeFromStage(this.animation);
         }
         this.animation.removeEventListener(this.animation.EVENT_END,this.onAnimationEnd);
         this.animation.removeEventListener(this.animation.EVENT_PRE_END,this.onAnimationEnd);
         this.dispatchCompleteEvent();
      }
      
      protected function onAnimationPreEnd(param1:Event) : void
      {
         param1.stopImmediatePropagation();
         this.animation.removeEventListener(this.animation.EVENT_PRE_END,this.onAnimationEnd);
         this.dispatchPreCompleteEvent();
      }
      
      public function get spriteAnimation() : AbBaseRenderItem
      {
         return this.animation;
      }
      
      protected function get showAnimation() : Boolean
      {
         return BattleConfiger.showAnimation;
      }
   }
}

