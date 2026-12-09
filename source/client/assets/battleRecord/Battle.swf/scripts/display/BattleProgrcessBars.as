package display
{
   import com.greensock.TweenMax;
   import flash.filters.GlowFilter;
   import flash.text.TextFormat;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.progressBar.ProgressBar;
   import sourceManager.SourceManager;
   import util.ChineseString;
   import util.DisplayHelper;
   
   public class BattleProgrcessBars extends ProgressBar
   {
      
      public var valueInfo:Label;
      
      protected var barName:Label;
      
      protected var propertyName:String;
      
      public var max:uint;
      
      protected var _current:uint;
      
      protected var format:TextFormat;
      
      protected var progressBG:UISkin;
      
      public var showCurrentAndMax:Boolean = true;
      
      public function BattleProgrcessBars(param1:uint, param2:uint = 90, param3:String = "", param4:UISkin = null, param5:UISkin = null, param6:uint = 120, param7:TextFormat = null, param8:UISkin = null)
      {
         this.progressBG = param8;
         if(this.progressBG == null)
         {
            this.progressBG = SourceManager.instance.getSkinByName(BattleSkinNames.BATTLE_GRAY_PROGRESS_BAR_PROGRESSSKIN);
         }
         super(param4,param5,param6);
         this.updateUI();
         if(this.progressBG != null)
         {
            if(Boolean(bgSkin) && this.progressBG.height < this.bgSkin.height)
            {
               this.progressBG.y += (this.bgSkin.height - this.progressBG.height) / 2;
            }
            this.progressBG.width = param6;
            this.addChildAt(this.progressBG,0);
         }
         if(Boolean(this.proSkin) && Boolean(this.bgSkin))
         {
            this.setChildIndex(this.proSkin,1);
            if(this.proSkin.height != this.bgSkin.height)
            {
               if(this.proSkin.height < this.bgSkin.height)
               {
                  this.proSkin.y += (this.bgSkin.height - this.proSkin.height) / 2;
               }
            }
         }
         this.cueSpeed = 1.5;
         this.max = param1;
         this._current = param2;
         this.propertyName = param3;
         this.format = param7;
         this.addUI();
      }
      
      protected function addUI() : void
      {
         if(this.format == null)
         {
            this.format = new TextFormat("Verdana",9,16777215,null,null,null,null,null,"center");
         }
         this.updateProgressByVal(this._current,this.max,true);
         this.valueInfo = new Label(this._current + "/" + this.max,this.format,[new GlowFilter(2565927,1,3,3,150)],false);
         this.valueInfo.width = this.bgSkin.width;
         this.addChild(this.valueInfo);
         this.valueInfo.width;
         this.valueInfo.height;
         this.width;
         this.height;
         this.refreshLabelPosition();
         if(Boolean(this.propertyName) && this.propertyName != "")
         {
            this.barName = new Label(this.propertyName,this.format,[new GlowFilter(2565927,1,3,3,150)]);
            this.addChild(this.barName);
            this.barName.width;
            this.barName.x = -this.barName.width;
            this.barName.y = this.valueInfo.y;
         }
      }
      
      protected function refreshLabelPosition() : void
      {
         this.valueInfo.x = (this.cueMaxLen - this.valueInfo.getBounds(this).width) / 2;
         this.valueInfo.y = (10 - this.valueInfo.height) / 2;
      }
      
      protected function removeUI() : void
      {
         if(this.valueInfo)
         {
            DisplayHelper.removeFromStage(this.valueInfo);
            this.valueInfo = null;
         }
         if(this.barName)
         {
            DisplayHelper.removeFromStage(this.barName);
            this.barName = null;
         }
      }
      
      public function updata(param1:uint) : void
      {
         if(this.parent)
         {
            this.updateProgressByVal(param1,this.max,true);
         }
         else
         {
            this.updateProgressByVal(param1,this.max);
         }
      }
      
      override public function updateProgressByVal(param1:int, param2:int, param3:Boolean = false) : void
      {
         var _loc5_:String = null;
         var _loc6_:String = null;
         if(param3 && (this.parent == null || this.root == null))
         {
            throw new Error("::bug id : 2012-4-19 15:20:07");
         }
         if(param1 > param2)
         {
            param2 = param1;
         }
         var _loc4_:Number = param1 / param2;
         _loc4_ = 0;
         param2 == 0 && (_loc4_);
         this._current = param1 <= 0 ? 0 : uint(param1);
         this.max = param2;
         this.updateProgress(_loc4_,param3);
         if(this.showCurrentAndMax)
         {
            if(param2 >= 1000000)
            {
               _loc5_ = ChineseString.desNumInSingle(this.max);
               _loc6_ = ChineseString.desNumInSingle(this._current);
            }
            else
            {
               _loc5_ = this.max.toString();
               _loc6_ = this._current.toString();
            }
            this.valueInfo.text = _loc6_ + "/" + _loc5_;
         }
         else
         {
            this.valueInfo.text = this._current.toString();
         }
         this.refreshLabelPosition();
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
         TweenMax.killTweensOf(this.proSkin);
         if(param2)
         {
            TweenMax.to(this.proSkin,this.cueSpeed,{"width":this.cueMaxLen * param1 >> 0});
         }
         else
         {
            this.proSkin.width = this.cueMaxLen * param1 >> 0;
         }
      }
      
      override public function dispose() : void
      {
         TweenMax.killTweensOf(this.proSkin);
         TweenMax.killTweensOf(this);
         TweenMax.killChildTweensOf(this);
         super.dispose();
         this.removeUI();
      }
      
      public function set showLabel(param1:Boolean) : void
      {
         if(this.valueInfo)
         {
            this.valueInfo.visible = param1;
         }
         if(this.barName)
         {
            this.barName.visible = param1;
         }
      }
   }
}

