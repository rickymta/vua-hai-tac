package mmo.ui.control.progressBar
{
   import com.greensock.TweenMax;
   import flash.display.DisplayObject;
   import flash.filters.GlowFilter;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import util.DisplayHelper;
   
   public class ManlyProgressBar extends ProgressBar
   {
      
      public var valueInfo:Label;
      
      public var barName:Label;
      
      protected var propertyName:String;
      
      protected var max:uint;
      
      protected var _current:uint;
      
      protected var format:TextFormat;
      
      protected var progressBG:UISkin;
      
      public var showCurrentAndMax:Boolean = true;
      
      public var proValueArr:Array = [];
      
      public var curProLvl:int;
      
      public function ManlyProgressBar(param1:String = "", param2:uint = 120, param3:UISkin = null, param4:UISkin = null, param5:Boolean = true)
      {
         if(param3 == null)
         {
            param3 = UIManager.getUISkin("pro_org");
         }
         if(!param4)
         {
         }
         super(param3,param4,param2);
         this.progressBG = param4;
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
               if(param5)
               {
                  this.addChildAt(this.progressBG,0);
               }
            }
         }
         this.updateUI();
         if(Boolean(this.proSkin) && Boolean(this.bgSkin))
         {
            if(param5)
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
      
      public function fixBgSkinXY(param1:int, param2:int, param3:int) : void
      {
         if(this.bgSkin)
         {
            this.bgSkin.x = param1;
            this.bgSkin.y = param2;
            this.bgSkin.width = param3;
         }
      }
      
      public function fixBarTxtXY(param1:int, param2:int) : void
      {
         if(this.valueInfo)
         {
            this.valueInfo.y = param2;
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
         this.valueInfo.y = (this.proSkin.y - this.valueInfo.textHeight) / 2 + 7;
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
      
      public function refreshBarSkinAndBarBg(param1:String, param2:String) : void
      {
         if(this.bgSkin)
         {
            if(this.bgSkin.parent)
            {
               this.bgSkin.parent.removeChild(this.bgSkin);
               this.bgSkin = null;
            }
            this.bgSkin = UIManager.getUISkin(param2);
            this.bgSkin.width = 125;
            addChild(this.bgSkin);
         }
         if(this.proSkin)
         {
            if(this.proSkin.parent)
            {
               this.proSkin.parent.removeChild(this.proSkin);
               this.proSkin = null;
            }
            this.proSkin = UIManager.getUISkin(param1);
            addChild(this.proSkin);
         }
         if(this.valueInfo)
         {
            if(this.valueInfo.parent)
            {
               setChildIndex(DisplayObject(this.valueInfo),this.valueInfo.parent.numChildren - 1);
            }
         }
      }
      
      override public function updateProgressByVal(param1:int, param2:int, param3:Boolean = false) : void
      {
         var _loc5_:String = null;
         var _loc6_:String = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:Number = NaN;
         var _loc4_:int = this.getGradeNum(param1);
         if(this.curProLvl != 0)
         {
            _loc4_ = this.curProLvl;
         }
         if(_loc4_ <= 0)
         {
            _loc5_ = "ManlymGrade1";
            _loc6_ = "ManlymGrade0";
            this.refreshBarSkinAndBarBg(_loc5_,_loc6_);
         }
         else
         {
            _loc7_ = int(_loc4_ % 10);
            _loc5_ = "ManlymGrade" + (_loc7_ + 1);
            if(_loc4_ - 1 == 0)
            {
               _loc6_ = "ManlymGrade0";
            }
            else
            {
               _loc6_ = "ManlymGrade0";
            }
            this.refreshBarSkinAndBarBg(_loc5_,_loc6_);
         }
         if(param1 >= param2)
         {
            if(param1 > int(this.proValueArr[this.proValueArr.length - 1]))
            {
               param1 = int(this.proValueArr[this.proValueArr.length - 1]);
               param2 = param1;
            }
            else if(param1 < int(this.proValueArr[this.proValueArr.length - 1]))
            {
               if(this.curProLvl == 0)
               {
                  param2 = int(this.proValueArr[_loc4_]);
               }
               else
               {
                  param2 = int(this.proValueArr[this.curProLvl]);
               }
               this.curProLvl = 0;
            }
            else
            {
               param2 = param1;
            }
         }
         if(this.showCurrentAndMax)
         {
            this.valueInfo.text = param1 + "/" + param2;
         }
         else
         {
            this.valueInfo.text = this._current.toString();
         }
         if(_loc4_ > 0)
         {
            param2 = int(this.proValueArr[_loc4_]);
            _loc8_ = int(this.proValueArr[_loc4_ - 1]);
            param1 -= _loc8_;
            if(param1 == 0)
            {
               param1 = 1;
            }
            param2 -= _loc8_;
            _loc9_ = param1 / param2;
            _loc9_ = 0;
            param2 == 0 && (_loc9_);
            this._current = param1;
            this.max = param2;
            this.updateProgress(_loc9_,param3);
         }
         else
         {
            _loc9_ = param1 / param2;
            _loc9_ = 0;
            param2 == 0 && (_loc9_);
            this._current = param1;
            this.max = param2;
            this.updateProgress(_loc9_,param3);
         }
      }
      
      public function getGradeNum(param1:int) : int
      {
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:int = int(this.proValueArr.length);
         if(param1 >= this.proValueArr[_loc3_ - 1])
         {
            return _loc3_ - 1;
         }
         var _loc4_:int = 0;
         while(_loc4_ < this.proValueArr.length)
         {
            _loc5_ = _loc4_ + 1;
            if(_loc4_ == this.proValueArr.length - 1)
            {
               _loc5_ = _loc4_;
               break;
            }
            if(param1 <= this.proValueArr[0])
            {
               _loc2_ = _loc4_;
               break;
            }
            if(param1 > this.proValueArr[_loc4_] && param1 <= this.proValueArr[_loc5_])
            {
               _loc2_ = _loc5_;
               break;
            }
            _loc4_++;
         }
         return _loc2_;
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

