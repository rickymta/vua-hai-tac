package manlymodule.mvc.view.components
{
   import com.greensock.TweenLite;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import game.data.MainData;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import manlymodule.mvc.model.vo.IslandVO;
   import manlymodule.mvc.view.utils.GL;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class TrialLayerComp extends UISprite
   {
      
      public static const BTN_BELLY:String = "ManlyModuleBTNS0";
      
      public static const BTN_GOLD:String = "ManlyModuleBTNS2";
      
      public static const BTN_GOLD_ALL_1:String = "ManlyModuleBTNS3";
      
      public static const BTN_GOLD_ALL_2:String = "ManlyModuleBTNS4";
      
      public static const BTN_PARTNER:String = "BTN_PARTNER";
      
      public static const BTN_FORMATION:String = "BTN_FORMATION";
      
      public static const BTN_BELLY_TWEENTY:String = "ManlyModuleBTNS1";
      
      private var _sceneBTN:SceneBTNComp;
      
      private var _islandBox:MovieClip;
      
      private var _islandAll:MovieClip;
      
      private var _now:MovieClip;
      
      private var _bossAll:Vector.<MovieClip>;
      
      private var _btnBox:UISprite;
      
      private var _btnNum:Vector.<Label>;
      
      private var _btns:Vector.<ImgButton>;
      
      private var _bellyTimes:Label;
      
      private var _goldTimes:Label;
      
      private var _inofLabel1:Label;
      
      private var _inofLabel2:Label;
      
      private var _tip:TipComp;
      
      private var _overGlow:MovieClip;
      
      private var _nowGlow:MovieClip;
      
      private var _islandInfo:IslandInfoComp;
      
      private var _propertyComp:PropertyComp;
      
      public var lvUpBtn:ImgButton;
      
      public var senceName:String = "manlymodule.AllScene";
      
      public var twoManlyLookHeroBtn:ImgButton;
      
      private var upMC:MovieClip;
      
      public function TrialLayerComp()
      {
         super();
      }
      
      public function initUI() : void
      {
         var _loc1_:int = 0;
         var _loc3_:ImgButton = null;
         var _loc5_:UISkin = null;
         var _loc6_:UISkin = null;
         var _loc7_:Label = null;
         var _loc12_:int = 0;
         this.lvUpBtn = new ImgButton(UIManager.getMultiUISkin("manlySenceLvUpBtn"));
         this.lvUpBtn.x = 200 + 392;
         this.lvUpBtn.y = 34;
         this.upMC = AssetManager.getMc("DailySign_UpMC");
         this.upMC.x = this.lvUpBtn.x;
         this.upMC.mouseChildren = false;
         this.upMC.mouseEnabled = false;
         this.upMC.scaleX = 2;
         this.upMC.scaleY = 2;
         this.upMC.y = this.lvUpBtn.y - 2;
         if(MainData.getInstance().manlyData.manlyLv != 0)
         {
            this.lvUpBtn.visible = false;
            this.upMC.stop();
            this.upMC.visible = false;
         }
         else
         {
            _loc12_ = int(XmlManager.domineer.children().attribute("needlevel"));
            if(MainData.getInstance().groupData.roleModle.level >= _loc12_)
            {
               this.lvUpBtn.visible = true;
               this.upMC.play();
               this.upMC.visible = true;
            }
            else
            {
               this.lvUpBtn.visible = false;
               this.upMC.stop();
               this.upMC.visible = false;
            }
         }
         this._islandBox = addChild(AssetManager.getMc(this.senceName)) as MovieClip;
         this._islandAll = this._islandBox.getChildAt(1) as MovieClip;
         this._now = this._islandBox.addChild(AssetManager.getMc("manlymodule.NowScene")) as MovieClip;
         this._now.visible = false;
         this._now.mouseChildren = false;
         this._now.mouseEnabled = false;
         this._inofLabel1 = addChild(new Label("",TextFormatLib.format_0xFFF600_12px)) as Label;
         this._inofLabel1.width = 185;
         this._inofLabel1.wordWrap = true;
         this._inofLabel2 = addChild(new Label("",TextFormatLib.format_0xFFF600_12px)) as Label;
         this._bellyTimes = addChild(new Label("",TextFormatLib.format_0xFFF600_12px)) as Label;
         this._goldTimes = addChild(new Label("",TextFormatLib.format_0xFFF600_12px)) as Label;
         this._btnBox = addChild(new UISprite()) as UISprite;
         this._btnBox.x = 390;
         var _loc2_:UISkin = this._btnBox.addChild(UIManager.getUISkin("text_bg_15")) as UISkin;
         _loc2_.setSize(600,92);
         var _loc4_:Array = [BTN_BELLY,BTN_BELLY_TWEENTY,BTN_GOLD,BTN_GOLD_ALL_1,BTN_GOLD_ALL_2];
         this._btnNum = new Vector.<Label>();
         this._btns = new Vector.<ImgButton>();
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            this._btns[_loc1_] = _loc3_ = this._btnBox.addChild(new ImgButton(UIManager.getMultiUISkin("ManlyModuleBTNS" + _loc1_))) as ImgButton;
            _loc3_.x = 20 + _loc1_ * 145 - 40;
            _loc3_.y = 10;
            _loc3_.name = _loc4_[_loc1_];
            _loc6_ = this._btnBox.addChild(UIManager.getUISkin("text_bg_11")) as UISkin;
            _loc6_.setSize(92,20);
            _loc6_.x = _loc3_.x + 10;
            _loc6_.y = 62;
            this._btnNum[_loc1_] = _loc7_ = this._btnBox.addChild(new Label("",TextFormatLib.format_0xffed89_12px)) as Label;
            if(_loc1_ <= 1)
            {
               _loc5_ = this._btnBox.addChild(UIManager.getUISkin("belly")) as UISkin;
            }
            else
            {
               _loc5_ = this._btnBox.addChild(UIManager.getUISkin("gold")) as UISkin;
            }
            _loc5_.x = _loc6_.x + 6;
            _loc5_.y = _loc6_.y + 2;
            _loc7_.x = _loc6_.x + 26;
            _loc7_.y = _loc6_.y + 1;
            _loc7_.width = 66;
            _loc7_.autoSize = TextFieldAutoSize.CENTER;
            _loc1_++;
         }
         this._islandInfo = addChild(new IslandInfoComp()) as IslandInfoComp;
         this._propertyComp = addChild(new PropertyComp()) as PropertyComp;
         this._propertyComp.x = 20;
         this._propertyComp.y = 65;
         var _loc8_:ImgButton = addChild(new ImgButton(UIManager.getMultiUISkin("formation2"))) as ImgButton;
         _loc8_.name = BTN_FORMATION;
         var _loc9_:ImgButton = addChild(new ImgButton(UIManager.getMultiUISkin("partner2"))) as ImgButton;
         _loc9_.name = BTN_PARTNER;
         this.twoManlyLookHeroBtn = new ImgButton(UIManager.getMultiUISkin("soul_Help_button"));
         addChild(this.twoManlyLookHeroBtn);
         if(MainData.getInstance().manlyData.manlyLv == 0)
         {
            _loc9_.x = 78;
            _loc8_.x = _loc9_.x + _loc9_.width + 10;
            _loc8_.y = 322;
            _loc9_.y = 326;
            this.twoManlyLookHeroBtn.x = _loc8_.x + _loc8_.width + 10;
            this.twoManlyLookHeroBtn.y = _loc9_.y;
         }
         else
         {
            this.twoManlyLookHeroBtn.visible = true;
            _loc9_.x = 78 + 993;
            _loc8_.x = _loc9_.x + _loc9_.width + 10;
            _loc8_.y = 322 - 233;
            _loc9_.y = 326 - 233;
            this.twoManlyLookHeroBtn.x = _loc8_.x + _loc8_.width + 10;
            this.twoManlyLookHeroBtn.y = _loc9_.y - 3;
         }
         var _loc10_:UISkin = addChild(UIManager.getUISkin("ManlyModuleTitle")) as UISkin;
         _loc10_.x = 41;
         _loc10_.y = 16;
         var _loc11_:String = "";
         if(MainData.getInstance().manlyData.manlyLv != 0)
         {
            _loc11_ = "manlyTwoHeroBtn";
         }
         this._sceneBTN = addChild(new SceneBTNComp(0,1,_loc11_)) as SceneBTNComp;
         this._sceneBTN.y = 16;
         this.layout();
         addChild(this.lvUpBtn);
         addChild(this.upMC);
      }
      
      public function info(param1:Array) : void
      {
         if(MainData.getInstance().manlyData.manlyLv != 0)
         {
            this._inofLabel1.htmlText = Globalization.getString("manlyBackWin.16") + "\n" + StringUtil.substitute(GL.MANLYMODULE21,param1[0]);
         }
         else
         {
            this._inofLabel1.htmlText = GL.MANLYMODULE27 + "\n" + StringUtil.substitute(GL.MANLYMODULE21,param1[0]);
         }
         if(MainData.getInstance().manlyData.manlyLv > 0)
         {
            this._inofLabel2.htmlText = StringUtil.substitute(Globalization.getString("ManlyModule.28"),10,param1[1],param1[2]) + "\n" + StringUtil.substitute(Globalization.getString("ManlyModule.28"),100,param1[1] * 10,param1[2] * 10);
         }
         else
         {
            this._inofLabel2.htmlText = StringUtil.substitute(GL.MANLYMODULE22,10,param1[1]) + "\n" + StringUtil.substitute(GL.MANLYMODULE22,100,param1[1] * 10);
         }
      }
      
      public function initIsland(param1:Vector.<IslandVO>) : void
      {
         var _loc2_:MovieClip = null;
         var _loc3_:IslandVO = null;
         var _loc5_:UISprite = null;
         var _loc6_:UISkin = null;
         var _loc7_:Label = null;
         var _loc4_:int = this._islandAll.numChildren;
         this._bossAll = new Vector.<MovieClip>(_loc4_,true);
         var _loc8_:* = int(_loc4_ - 1);
         while(_loc8_ > -1)
         {
            _loc2_ = this._islandAll.getChildAt(_loc8_) as MovieClip;
            _loc2_.mouseChildren = false;
            if(param1[_loc8_])
            {
               _loc3_ = param1[_loc8_];
               _loc5_ = _loc2_.addChild(new UISprite()) as UISprite;
               _loc6_ = _loc5_.addChild(UIManager.getUISkin("title_bg_red_manly")) as UISkin;
               _loc7_ = _loc5_.addChild(new Label(_loc3_.name + " Lv." + _loc3_.id,TextFormatLib.format_0xffed89_12px)) as Label;
               _loc7_.x = 10;
               _loc7_.y = 4;
               _loc6_.setSize(_loc7_.x + _loc7_.textWidth + 16,28);
               _loc5_.x = (_loc2_.width - _loc5_.width) / 2;
               _loc5_.y = _loc2_.height - 28;
               if(Core.dataLib.chkData(_loc3_.bossURL))
               {
                  this._loadEnd([_loc8_,_loc3_.bossURL]);
               }
               else
               {
                  Core.dataLib.load([_loc3_.bossURL],this._loadEnd,null,null,0,null,0,0,[_loc8_,_loc3_.bossURL]);
               }
            }
            _loc8_--;
         }
      }
      
      private function _loadEnd(param1:Array) : void
      {
         var _loc2_:int = int(param1[0]);
         var _loc3_:String = param1[1];
         var _loc4_:MovieClip = this._islandAll.getChildAt(_loc2_) as MovieClip;
         var _loc5_:MovieClip = this._bossAll[_loc2_] = addChild(Core.dataLib.getObject(_loc3_) as MovieClip) as MovieClip;
         _loc5_.play();
         var _loc6_:Number = _loc4_.getChildAt(0).width;
         var _loc7_:Number = _loc4_.getChildAt(0).height;
         _loc5_.x = _loc4_.x + _loc6_ / 2;
         _loc5_.y = _loc4_.y + _loc7_ - _loc7_ / 3;
         _loc5_.mouseChildren = false;
         _loc5_.mouseEnabled = false;
         addChild(this._sceneBTN);
      }
      
      public function updateIsland(param1:IslandVO, param2:IslandVO = null) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = this._islandAll.numChildren - 1;
         if(param2)
         {
            _loc4_ = param2.id - 1;
            if(_loc4_ < 0)
            {
               _loc4_ = 0;
            }
            else if(_loc4_ > _loc3_)
            {
               _loc4_ = _loc3_;
            }
            if(Core.dataLib.chkData(param2.bossURL))
            {
               this._loadEnd([_loc4_,param2.bossURL]);
            }
            else
            {
               Core.dataLib.load([param2.bossURL],this._loadEnd,null,null,0,null,0,0,[_loc4_,param2.bossURL]);
            }
         }
         this._now.visible = true;
         var _loc5_:MovieClip = this._islandAll.getChildAt(param1.id - 1) as MovieClip;
         if(this._nowGlow)
         {
            this._nowGlow.filters = [];
            this._nowGlow = null;
         }
         this._nowGlow = _loc5_.getChildAt(0) as MovieClip;
         this._nowGlow.filters = [new GlowFilter(16776193,1,6,6,10,1,true)];
         this._now.x = _loc5_.x + (this._nowGlow.width >> 1);
         this._now.y = _loc5_.y + (this._nowGlow.height >> 1);
         this._islandInfo.update(param1);
      }
      
      public function updateBTN(param1:int, param2:int, param3:int) : void
      {
         if(param3)
         {
            this._btnNum[param1].text = String(param3);
         }
         this._btns[param1].enabled = Boolean(param2);
         if(param1 == 3)
         {
            if(param2 < 10)
            {
               this._btns[3].enabled = false;
            }
            else
            {
               this._btns[3].enabled = true;
            }
         }
         if(param1 == 4)
         {
            if(param2 < 100)
            {
               this._btns[4].enabled = false;
            }
            else
            {
               this._btns[4].enabled = true;
            }
         }
         if(param1 == 1)
         {
            if(param2 < 20)
            {
               this._btns[1].enabled = false;
            }
            else
            {
               this._btns[1].enabled = true;
            }
         }
         if(param1 == 0 || param1 == 1)
         {
            this._bellyTimes.htmlText = StringUtil.substitute(GL.MANLYMODULE8,param2);
         }
         else
         {
            this._goldTimes.htmlText = StringUtil.substitute(GL.MANLYMODULE9,param2);
         }
         this.layout();
      }
      
      public function updateTip(param1:String = null, param2:DisplayObject = null) : void
      {
         if(this._tip)
         {
            if(this._tip.parent)
            {
               this._tip.parent.removeChild(this._tip);
            }
            this._tip.dispose();
            this._tip = null;
         }
         if(this._overGlow)
         {
            this._overGlow.filters = [];
            this._overGlow = null;
         }
         if(param1)
         {
            this._tip = stage.addChild(new TipComp(param1)) as TipComp;
            if(param2 is MovieClip)
            {
               this._tip.x = param2.x + param2.width - 30;
               this._tip.y = param2.y;
            }
            else
            {
               this._tip.x = this._btnBox.x + param2.x + 45;
               this._tip.y = this._btnBox.y + param2.y - this._tip.height - 15;
            }
            if(this._tip.x < 0)
            {
               this._tip.x = 0;
            }
            else if(this._tip.x + this._tip.width > Core.stgW)
            {
               this._tip.x = Core.stgW - this._tip.width;
            }
            if(this._tip.y < 0)
            {
               this._tip.y = 0;
            }
            else if(this._tip.y + this._tip.height > Core.stgH)
            {
               this._tip.x = Core.stgH - this._tip.height;
            }
            if(param2 is MovieClip && (param2 as MovieClip).getChildAt(0) != this._nowGlow)
            {
               this._overGlow = (param2 as MovieClip).getChildAt(0) as MovieClip;
               this._overGlow.filters = [new GlowFilter(16776193,1,6,6,10,1,true)];
            }
         }
      }
      
      public function trialPlay(param1:IslandVO, param2:Array, param3:int) : void
      {
         var _loc11_:Array = null;
         var _loc12_:MovieClip = null;
         var _loc13_:Number = NaN;
         var _loc14_:int = 0;
         var _loc15_:Number = NaN;
         var _loc16_:* = 0;
         var _loc17_:* = 0;
         this._now.visible = false;
         var _loc4_:MovieClip = this._islandAll.getChildAt(param1.id - 1) as MovieClip;
         var _loc5_:Number = _loc4_.getChildAt(0).width;
         var _loc6_:Number = _loc4_.getChildAt(0).height;
         var _loc7_:Number = _loc4_.x + _loc5_ / 2;
         var _loc8_:Number = _loc4_.y + _loc6_ / 2;
         var _loc9_:MovieClip = addChild(AssetManager.getMc("manlymodule.Fighting")) as MovieClip;
         _loc9_.mouseChildren = false;
         _loc9_.mouseEnabled = false;
         _loc9_.x = _loc7_;
         _loc9_.y = _loc4_.y + _loc6_ - _loc6_ / 5;
         _loc9_.gotoAndStop(1);
         var _loc10_:Number = _loc9_.totalFrames / Core.stg.frameRate;
         if(param2.length)
         {
            _loc11_ = param2.shift();
            _loc16_ = int(_loc11_.length - 1);
            while(_loc16_ > -1)
            {
               _loc14_ = int(_loc11_[_loc16_][0]);
               switch(_loc14_)
               {
                  case 0:
                     _loc13_ = 104 - 40;
                     break;
                  case 1:
                     _loc13_ = 180 - 50;
                     break;
                  case 2:
                     _loc13_ = 255 - 60;
                     break;
                  case 3:
                     _loc13_ = 405 - 80;
               }
               _loc15_ = _loc16_ * 0.4 + _loc10_ - 0.4;
               _loc17_ = 4;
               while(_loc17_ > -1)
               {
                  if(_loc14_ == 3)
                  {
                     _loc12_ = addChild(AssetManager.getMc("manlymodule.PropertySmall" + int(_loc14_ + 1))) as MovieClip;
                  }
                  else
                  {
                     _loc12_ = addChild(AssetManager.getMc("manlymodule.PropertySmall" + _loc14_)) as MovieClip;
                  }
                  _loc12_.x = _loc7_;
                  _loc12_.y = _loc8_;
                  if(_loc17_ == 0)
                  {
                     TweenLite.to(_loc12_,0.6 + _loc17_ * 0.2,{
                        "delay":_loc15_,
                        "x":50,
                        "y":_loc13_ + 30,
                        "onComplete":this._onCompleteProperty,
                        "onCompleteParams":[_loc12_,_loc11_[_loc16_]]
                     });
                  }
                  else
                  {
                     TweenLite.to(_loc12_,0.6 + _loc17_ * 0.2,{
                        "delay":_loc15_,
                        "x":50,
                        "y":_loc13_ + 30,
                        "onComplete":this._onCompleteProperty,
                        "onCompleteParams":[_loc12_,null]
                     });
                  }
                  _loc17_--;
               }
               _loc16_--;
            }
         }
         TweenLite.to(_loc9_,_loc10_ + 0.2,{
            "frame":_loc9_.totalFrames,
            "onComplete":this._onCompleteFighting,
            "onCompleteParams":[_loc9_,_loc11_,param3]
         });
      }
      
      private function _onCompleteFighting(param1:MovieClip, param2:Array, param3:int) : void
      {
         if(Boolean(param1) && Boolean(param1.parent))
         {
            param1.parent.removeChild(param1);
         }
         AppFacade.instance.sendNotification(NoticeConst.MANLY_TRIAL,[param2,param3]);
         this._now.visible = true;
      }
      
      private function _onCompleteProperty(param1:MovieClip, param2:Array) : void
      {
         var _loc3_:Point = null;
         var _loc4_:TextFormat = null;
         if(param2)
         {
            _loc3_ = new Point();
            _loc3_.x = 245;
            switch(param2[0])
            {
               case 0:
                  _loc3_.y = 128 - 40;
                  _loc4_ = TextFormatLib.format_0xffeb0d_18px;
                  break;
               case 1:
                  _loc3_.y = 202 - 50;
                  _loc4_ = TextFormatLib.format_0x39fe47_18px;
                  break;
               case 2:
                  _loc3_.y = 280 - 60;
                  _loc4_ = TextFormatLib.format_0xc1263f_18px;
                  break;
               case 3:
                  _loc3_.y = 436 - 80;
                  _loc4_ = TextFormatLib.format_0x207CED_18px;
            }
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "delay":3,
               "text":"+" + param2[1],
               "point":_loc3_,
               "textFormat":_loc4_
            });
         }
         if(Boolean(param1) && Boolean(param1.parent))
         {
            param1.parent.removeChild(param1);
         }
      }
      
      public function layout() : void
      {
         this._sceneBTN.x = Core.stgW - this._sceneBTN.width - 10;
         this._btnBox.y = Core.stgH - this._btnBox.height;
         this._islandInfo.x = Core.stgW - this._islandInfo.width;
         this._islandInfo.y = Core.stgH - this._islandInfo.height >> 1;
         var _loc1_:Number = Math.max(this._bellyTimes.textWidth,this._goldTimes.textWidth,this._inofLabel1.textWidth);
         this._inofLabel2.wordWrap = true;
         this._inofLabel2.width = _loc1_;
         this._inofLabel1.x = this._inofLabel2.x = this._goldTimes.x = this._bellyTimes.x = Core.stgW - _loc1_ - 4;
         this._goldTimes.y = Core.stgH - this._goldTimes.textHeight - 12;
         this._bellyTimes.y = this._goldTimes.y - this._bellyTimes.textHeight;
         this._inofLabel2.y = this._bellyTimes.y - this._inofLabel2.textHeight;
         this._inofLabel1.y = this._inofLabel2.y - this._inofLabel1.textHeight;
      }
      
      public function get islandAll() : MovieClip
      {
         return this._islandAll;
      }
      
      public function get propertyComp() : PropertyComp
      {
         return this._propertyComp;
      }
      
      public function get btns() : Vector.<ImgButton>
      {
         return this._btns;
      }
      
      public function get btnBox() : UISprite
      {
         return this._btnBox;
      }
   }
}

