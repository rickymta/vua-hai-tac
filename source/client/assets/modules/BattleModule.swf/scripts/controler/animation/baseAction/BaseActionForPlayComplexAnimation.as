package controler.animation.baseAction
{
   import controler.BattleConstNames;
   import display.AbBaseRenderItem;
   import display.RenderManager;
   import display.grid.Parallelogram;
   import flash.events.Event;
   import mmo.ui.control.UISprite;
   import model.PlayerListModel;
   import model.PlayerModel;
   import sourceManager.SourceManager;
   import util.TransFormToolOfBattleNineGrid;
   
   public class BaseActionForPlayComplexAnimation extends BaseAction
   {
      
      private var _position:Parallelogram;
      
      private var _animationName:String;
      
      private var _animation:AbBaseRenderItem;
      
      private var _flop:Boolean = false;
      
      private var _attacker:PlayerModel;
      
      private var _isSameSide:Boolean = false;
      
      private var _round:int;
      
      public function BaseActionForPlayComplexAnimation(param1:String, param2:Parallelogram, param3:int, param4:int, param5:Boolean = false)
      {
         super();
         this._animationName = param1;
         this._position = param2;
         this._attacker = PlayerListModel.instance.indexPlayer(param3);
         this._flop = this._attacker ? this._attacker.postion.needFlop : false;
         this._isSameSide = param5;
         this._round = param4;
         if(Boolean(this._animationName) && Boolean(this._animationName != "") && Boolean(this._position))
         {
            this._animation = SourceManager.instance.getRenderItem(this.animationName);
            this._animation.x = this._position.centerPoint.x;
            this._animation.y = this._position.centerPoint.y;
         }
      }
      
      override public function start() : void
      {
         var _loc1_:UISprite = null;
         if(Boolean(this._animationName && this._animationName != "" && this._position) && Boolean(SourceManager.instance.hasDefine(this._animationName)) && Boolean(this._attacker))
         {
            if(this._round == 0 || this._attacker.isDead && this._isSameSide)
            {
               this.dispatchCompleteEvent();
               return;
            }
            if(this._flop)
            {
               TransFormToolOfBattleNineGrid.flop(this._animation);
            }
            _loc1_ = SourceManager.instance.warLayer;
            if(this._animationDeep > 0)
            {
               if(_loc1_.numChildren > this._animationDeep + 1)
               {
                  _loc1_.addChildAt(this._animation,this._animationDeep + 1);
               }
               else
               {
                  _loc1_.addChild(this._animation);
               }
            }
            else
            {
               _loc1_.addChild(this._animation);
            }
            this._animation.addEventListener(BattleConstNames.SPRITE_ANIAMTIIN_KEY_FRAME,this.onKeyFrame);
            this._animation.addEventListener(this._animation.EVENT_PRE_END,this.handlePreEnd);
            this._animation.addEventListener(this._animation.EVENT_END,this.handleComplete);
            RenderManager.instance.addToRenderList(this);
         }
         else
         {
            this.dispatchCompleteEvent();
         }
      }
      
      override public function upDate() : void
      {
         if(this._animation)
         {
            this._animation.upDate();
         }
      }
      
      protected function handleComplete(param1:Event) : void
      {
         param1.stopImmediatePropagation();
         this.dispatchCompleteEvent();
         this.dispose();
      }
      
      protected function handlePreEnd(param1:Event) : void
      {
         param1.stopImmediatePropagation();
         this._animation.removeEventListener(this._animation.EVENT_PRE_END,this.handlePreEnd);
         this.dispatchPreCompleteEvent();
      }
      
      protected function onKeyFrame(param1:Event) : void
      {
         param1.stopImmediatePropagation();
         this.dispatchEvent(new Event(BattleConstNames.SPRITE_ANIAMTIIN_KEY_FRAME));
      }
      
      protected function onPreEnd(param1:Event) : void
      {
         param1.stopImmediatePropagation();
         this.dispatchPreCompleteEvent();
      }
      
      public function get keyFrameNumber() : int
      {
         if(this._animation)
         {
            return this._animation.keyFrameNumber;
         }
         return 0;
      }
      
      override public function dispose() : void
      {
         RenderManager.instance.removeFromRenderList(this);
         if(this._animation)
         {
            this._animation.removeEventListener(BattleConstNames.SPRITE_ANIAMTIIN_KEY_FRAME,this.onKeyFrame);
            this._animation.removeEventListener(this._animation.EVENT_PRE_END,this.handlePreEnd);
            this._animation.removeEventListener(this._animation.EVENT_END,this.handleComplete);
            if(this._animation.parent)
            {
               this._animation.parent.removeChild(this._animation);
            }
            this._animation = null;
         }
         super.dispose();
      }
      
      public function get animationName() : String
      {
         return this._animationName;
      }
   }
}

