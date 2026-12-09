package application.view.battleResult
{
   import com.greensock.TweenMax;
   import display.BattleProgrcessBars;
   import flash.display.DisplayObject;
   import flash.filters.GlowFilter;
   import flash.text.TextFormat;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   
   public class BattleResultProgressBar extends BattleProgrcessBars
   {
      
      private var totalPlayTime:uint;
      
      private var currentPlayTime:uint;
      
      private var maxValueList:Array;
      
      private var firstTimeValue:uint;
      
      private var lastTimeValue:uint;
      
      private var isProgress:Boolean;
      
      private var eachCostTime:Number;
      
      private var tweenStartValue:int;
      
      private var tween:TweenMax;
      
      private var refreshLabel:Boolean = false;
      
      private var percentModel:Boolean;
      
      public function BattleResultProgressBar(param1:uint, param2:uint = 90, param3:String = "", param4:UISkin = null, param5:UISkin = null, param6:uint = 120, param7:TextFormat = null, param8:UISkin = null)
      {
         super(param1,param2,param3,param4,param5,param6,param7,param8);
      }
      
      public function reset() : void
      {
         TweenMax.killTweensOf(this);
         TweenMax.killTweensOf(proSkin);
         TweenMax.killChildTweensOf(this);
         this.proSkin.width = 0.01;
         this.proSkin.visible = false;
         this.nowPro = 0;
         this.totalPlayTime = 0;
         this.currentPlayTime = 0;
         this.updateProgressByVal(1,this.max,false);
      }
      
      public function playMulityTime(param1:uint, param2:Number, param3:Array, param4:uint, param5:uint, param6:Boolean = true) : void
      {
         this.refreshLabel = false;
         this.percentModel = param6;
         if(Boolean(param3 && param3.length) && Boolean(param2) && Boolean(param1))
         {
            this.isProgress = true;
            this.reset();
            this.maxValueList = param3;
            this.totalPlayTime = param1;
            this.currentPlayTime = 0;
            this.firstTimeValue = param4;
            this.lastTimeValue = param5;
            this.eachCostTime = param2;
            this.runNext();
         }
      }
      
      override protected function addUI() : void
      {
         if(this.format == null)
         {
            this.format = new TextFormat("Verdana",9,16777215);
         }
         this.valueInfo = new Label(this._current + "/" + this.max,this.format,[new GlowFilter(2565927,1,3,3,1.5)]);
         this.addChild(this.valueInfo);
         this.valueInfo.width;
         this.valueInfo.height;
         this.width;
         this.height;
         this.valueInfo.x = (this.cueMaxLen - this.valueInfo.getBounds(this).width) / 2;
         this.valueInfo.y = (11 - this.valueInfo.height) / 2;
         if(Boolean(this.propertyName) && this.propertyName != "")
         {
            this.barName = new Label(this.propertyName,new TextFormat("宋体",12,16774606),[new GlowFilter(2565927,1,2,2,10)]);
            this.addChild(this.barName);
            this.barName.width;
            this.barName.x = -this.barName.width;
            this.barName.y = this.valueInfo.y - 2;
         }
         this.updateProgressByVal(this._current,this.max,false);
      }
      
      override public function updateProgress(param1:Number, param2:Boolean = false) : void
      {
         this.nowPro = param1;
         if(this.nowPro <= 0)
         {
            this.proSkin.visible = false;
            this.proSkin.width = 0.01;
            return;
         }
         this.proSkin.visible = true;
         TweenMax.killChildTweensOf(this);
         TweenMax.killTweensOf(this.proSkin);
         if(this.tween)
         {
            this.tween.setEnabled(false,false);
         }
         if(param2)
         {
            this.tween = TweenMax.to(this.proSkin,this.cueSpeed,{
               "width":this.cueMaxLen * param1 >> 0,
               "onUpdate":this.refreshOneTimeLabelInfo
            });
         }
         else
         {
            this.proSkin.width = this.cueMaxLen * param1 >> 0;
         }
      }
      
      private function refreshOneTimeLabelInfo() : void
      {
         var _loc1_:Number = NaN;
         if(this.tween)
         {
            _loc1_ = this.tween.totalProgress * this.nowPro * 100;
            this.valueInfo.text = (_loc1_ < 1 ? "0" : _loc1_.toFixed(0)) + "%";
            this.valueInfo.x = (this.cueMaxLen - this.valueInfo.getBounds(this).width) / 2;
         }
      }
      
      override public function dispose() : void
      {
         var _loc2_:DisplayObject = null;
         var _loc1_:* = int(this.numChildren - 1);
         while(_loc1_ >= 0)
         {
            _loc2_ = this.getChildAt(_loc1_);
            _loc1_--;
            TweenMax.killTweensOf(_loc2_);
         }
         TweenMax.killChildTweensOf(this);
         TweenMax.killTweensOf(this);
         if(this.tween)
         {
            this.tween.setEnabled(false,false);
            this.tween = null;
         }
         super.dispose();
      }
      
      private function runNext() : void
      {
         var _loc1_:Number = NaN;
         if(this.parent == null || this.stage == null)
         {
            TweenMax.killTweensOf(proSkin);
            TweenMax.killChildTweensOf(this);
            TweenMax.killChildTweensOf(this);
            if(this.tween)
            {
               this.tween.setEnabled(false,false);
            }
            return;
         }
         if(this.currentPlayTime == this.totalPlayTime - 1)
         {
            _loc1_ = this.lastTimeValue / this.maxValueList[this.currentPlayTime];
         }
         else
         {
            _loc1_ = 1;
         }
         if(this.currentPlayTime == 0)
         {
            this.proSkin.width = this.firstTimeValue / this.maxValueList[this.currentPlayTime] * this.cueMaxLen;
            if(this.percentModel)
            {
               this.valueInfo.text = (int(this.firstTimeValue / this.maxValueList[this.currentPlayTime]) * 100).toFixed(0) + "%";
            }
            else
            {
               this.valueInfo.text = this.firstTimeValue + "/" + this.maxValueList[this.currentPlayTime];
            }
         }
         else
         {
            this.proSkin.width = 0.01;
            if(this.percentModel)
            {
               this.valueInfo.text = (int(0 / this.maxValueList[this.currentPlayTime]) * 100).toFixed(0) + "%";
            }
            else
            {
               this.valueInfo.text = 0 + "/" + this.maxValueList[this.currentPlayTime];
            }
         }
         this.max = this.maxValueList[this.currentPlayTime];
         this.tween = TweenMax.to(this.proSkin,this.eachCostTime,{
            "width":this.cueMaxLen * _loc1_ >> 0,
            "onComplete":this.endCheck,
            "onUpdate":this.refreshLabelInfo
         });
      }
      
      private function refreshLabelInfo() : void
      {
         if(this.currentPlayTime != this.totalPlayTime - 1)
         {
            if(this.percentModel)
            {
               this.valueInfo.text = (this.tween.totalProgress * 100).toFixed(0) + "%";
            }
            else
            {
               this.valueInfo.text = Math.floor(this.maxValueList[this.currentPlayTime] * this.tween.totalProgress) + "/" + this.maxValueList[this.currentPlayTime];
            }
         }
         else if(this.percentModel)
         {
            this.valueInfo.text = (this.lastTimeValue / this.maxValueList[this.currentPlayTime] * 100).toFixed(0) + "%";
         }
         else
         {
            this.valueInfo.text = Math.floor(this.lastTimeValue * this.tween.totalProgress) + "/" + this.maxValueList[this.currentPlayTime];
         }
         refreshLabelPosition();
         this.nowPro = this.tween.totalProgress;
      }
      
      private function endCheck() : void
      {
         TweenMax.killTweensOf(proSkin);
         TweenMax.killChildTweensOf(this);
         ++this.currentPlayTime;
         if(this.currentPlayTime < this.totalPlayTime)
         {
            this.runNext();
         }
         else
         {
            this.isProgress = false;
         }
      }
   }
}

