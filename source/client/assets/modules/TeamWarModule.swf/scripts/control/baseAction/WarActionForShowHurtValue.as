package control.baseAction
{
   import com.greensock.TweenMax;
   import display.RoleModelOfTW;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import manager.SourceManagerOfTW;
   import util.DisplayHelper;
   
   public class WarActionForShowHurtValue extends AbWarBattleAction
   {
      
      private var _model:RoleModelOfTW;
      
      private var _postion:Point;
      
      private var _hpChange:int;
      
      private var _txt:TextField;
      
      private var animation:TweenMax;
      
      public function WarActionForShowHurtValue()
      {
         super();
      }
      
      override public function start() : void
      {
         var _loc1_:TextFormat = new TextFormat();
         _loc1_.size = 20;
         _loc1_.color = 16711680;
         this._txt = new TextField();
         if(SourceManagerOfTW.instance.textlayer == null)
         {
            this.dispatchEndEvt();
            return;
         }
         SourceManagerOfTW.instance.textlayer.addChild(this._txt);
         this._txt.x = this._postion.x;
         this._txt.y = this._postion.y;
         this._txt.defaultTextFormat = _loc1_;
         this._txt.text = this.hpChange.toString();
         this._txt.filters = [new GlowFilter(16777215,1,2,2,6.66)];
         this._txt.alpha = 0;
         this.animation = TweenMax.to(this._txt,0.6,{
            "y":this._txt.y - 35,
            "alpha":1,
            "onComplete":this.onEnd
         });
         if(this._model)
         {
            if(Boolean(this._model.ui && this._model.ui.bloodBar) && Boolean(this._model.ui.bloodBar.parent) && Boolean(this._model.ui.bloodBar.stage))
            {
               if(this._model.hpCurrent < 0)
               {
                  this._model.ui.bloodBar.updateProgressByVal(0,this._model.hpMax,false);
               }
               else
               {
                  this._model.ui.bloodBar.updateProgressByVal(this._model.hpCurrent - this._hpChange,this._model.hpMax,false);
               }
            }
         }
         this.dispatchEndEvt();
      }
      
      override public function reset() : void
      {
         super.reset();
         this._hpChange = 0;
         this._postion = null;
      }
      
      override public function dispose() : void
      {
         this.reset();
         if(this.animation)
         {
            this.animation.setEnabled(false,false);
            this.animation = null;
         }
         if(this.animation)
         {
            this.animation.kill();
            this.animation = null;
         }
         if(this._txt)
         {
            DisplayHelper.removeFromStage(this._txt);
            this._txt.filters = [];
            this._txt = null;
         }
         this._model = null;
         TweenMax.killTweensOf(this._txt);
      }
      
      private function onEnd() : void
      {
         this.dispose();
      }
      
      public function set hpChange(param1:int) : void
      {
         this._hpChange = param1;
      }
      
      public function get hpChange() : int
      {
         return this._hpChange;
      }
      
      public function get postion() : Point
      {
         return this._postion;
      }
      
      public function set postion(param1:Point) : void
      {
         this._postion = param1;
      }
      
      public function set model(param1:RoleModelOfTW) : void
      {
         this._model = param1;
      }
   }
}

