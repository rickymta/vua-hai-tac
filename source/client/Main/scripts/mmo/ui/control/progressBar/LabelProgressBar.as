package mmo.ui.control.progressBar
{
   import com.greensock.TweenMax;
   import flash.filters.GlowFilter;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import util.DisplayHelper;
   
   public class LabelProgressBar extends ProgressBar
   {
      
      public var valueInfo:Label;
      
      public var barName:Label;
      
      protected var propertyName:String;
      
      protected var max:uint;
      
      protected var _current:uint;
      
      protected var format:TextFormat;
      
      protected var progressBG:UISkin;
      
      public var showCurrentAndMax:Boolean = true;
      
      public function LabelProgressBar(param1:String = "", param2:uint = 120, param3:UISkin = null, param4:UISkin = null, param5:UISkin = null, param6:Boolean = true)
      {
         if(param3 == null)
         {
            param3 = UIManager.getUISkin("pro_org");
         }
         if(param4 == null)
         {
            param4 = UIManager.getUISkin("pro_bg_battle");
         }
         super(param3,param4,param2);
         this.progressBG = param5;
         if(this.progressBG == null)
         {
            this.progressBG = UIManager.getUISkin("pro_gray");
            if(this.progressBG != null)
            {
               if(Boolean(bgSkin) && this.progressBG.height < this.bgSkin.height)
               {
                  this.progressBG.y += (this.bgSkin.height - this.progressBG.height) / 2;
               }
               this.progressBG.width = param2;
               if(param6)
               {
                  this.addChildAt(this.progressBG,0);
               }
            }
         }
         this.updateUI();
         if(Boolean(this.proSkin) && Boolean(this.bgSkin))
         {
            if(param6)
            {
               this.setChildIndex(this.proSkin,1);
            }
            if(this.proSkin.height != this.bgSkin.height)
            {
               if(this.proSkin.height < this.bgSkin.height)
               {
                  this.proSkin.y += (this.bgSkin.height - this.proSkin.height) / 2;
               }
            }
         }
         this.cueSpeed = 1.5;
         this.propertyName = param1;
         this.mouseChildren = false;
         this.mouseEnabled = false;
         this.tabChildren = false;
         this.tabEnabled = false;
         this.addUI();
      }
      
      public function fixProSkinPositionTo(param1:int, param2:int) : void
      {
         if(this.proSkin)
         {
            this.proSkin.x = param1;
            this.proSkin.y = param2;
         }
      }
      
      protected function addUI() : void
      {
         if(this.format == null)
         {
            this.format = new TextFormat("Verdana",9,16777215,null,null,null,null,null,"center");
         }
         this.valueInfo = new Label(this._current + "/" + this.max,this.format,[new GlowFilter(2565927,1,3,3,150)],false);
         this.valueInfo.width = this.progressBG.width;
         this.valueInfo.y = (this.proSkin.y - this.valueInfo.textHeight) / 2 + 1;
         this.addChild(this.valueInfo);
         if(Boolean(this.propertyName) && this.propertyName != "")
         {
            this.barName = new Label(this.propertyName,this.format,[new GlowFilter(2565927,1,3,3,150)]);
            this.addChild(this.barName);
            this.barName.x = -this.barName.textWidth - 5;
            this.barName.y = this.valueInfo.y;
         }
      }
      
      protected function removeUI() : void
      {
         if(this.valueInfo)
         {
            DisplayHelper.removeFromStage(this.valueInfo);
            this.valueInfo.filters = [];
            this.valueInfo = null;
         }
         if(this.barName)
         {
            DisplayHelper.removeFromStage(this.barName);
            this.barName.filters = [];
            this.barName = null;
         }
      }
      
      public function updata(param1:uint) : void
      {
         this.updateProgressByVal(param1,this.max,true);
      }
      
      override public function updateProgressByVal(param1:int, param2:int, param3:Boolean = false) : void
      {
         if(param1 > param2)
         {
            param2 = param1;
         }
         var _loc4_:Number = param1 / param2;
         _loc4_ = 0;
         param2 == 0 && (_loc4_);
         this._current = param1;
         this.max = param2;
         this.updateProgress(_loc4_,param3);
         if(this.showCurrentAndMax)
         {
            this.valueInfo.text = this._current + "/" + this.max;
         }
         else
         {
            this.valueInfo.text = this._current.toString();
         }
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
         super.dispose();
         this.removeUI();
         TweenMax.killTweensOf(this.proSkin);
      }
      
      public function set barNameString(param1:String) : void
      {
         if(param1 != null)
         {
            this.barName.text = param1;
            this.barName.x = -this.barName.textWidth - 5;
            this.barName.y = this.valueInfo.y;
         }
      }
   }
}

