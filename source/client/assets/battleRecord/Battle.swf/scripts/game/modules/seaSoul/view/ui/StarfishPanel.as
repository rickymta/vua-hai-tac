package game.modules.seaSoul.view.ui
{
   import com.greensock.TweenLite;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.data.MainData;
   import game.data.seaSoul.SeaSoulData;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.modules.seaSoul.manager.PalaceBigInfo;
   import game.modules.seaSoul.manager.PalaceInfo;
   import game.modules.seaSoul.manager.SeaSoulManager;
   import game.modules.seaSoul.view.RefineSelectWin;
   import game.modules.seaSoul.view.component.StarfishItemMc;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class StarfishPanel extends Sprite
   {
      
      private var _seaFishMcArr:Array = [];
      
      private var _upgradeLayer:Sprite;
      
      private var _seaSoulNum:Label;
      
      private var _upgradeLabel:Label;
      
      private var _refineBtn:ImgButton;
      
      private var _refineMoreBtn:ImgButton;
      
      public var playTimer:Timer;
      
      public var upgradeHandler:Function;
      
      public var refineHandler:Function;
      
      private var _index:int = 0;
      
      private var _starfishIds:Array;
      
      public function StarfishPanel()
      {
         super();
         this.addUI();
      }
      
      private function addUI() : void
      {
         var _loc11_:StarfishItemMc = null;
         var _loc1_:UISkin = UIManager.getUISkin("seaSoulLine");
         this.addChild(_loc1_);
         var _loc2_:int = 0;
         while(_loc2_ < SeaSoulManager.SEAFISH_MAX)
         {
            _loc11_ = new StarfishItemMc();
            _loc11_.buttonMode = true;
            this.addChild(_loc11_);
            this._seaFishMcArr.push(_loc11_);
            _loc11_.addEventListener(MouseEvent.CLICK,this.onStarClick);
            switch(_loc2_)
            {
               case 9:
                  _loc11_.x = 352;
                  _loc11_.y = 21;
                  break;
               case 8:
                  _loc11_.x = 232;
                  _loc11_.y = 64;
                  break;
               case 7:
                  _loc11_.x = 494;
                  _loc11_.y = 64;
                  break;
               case 6:
                  _loc11_.x = 366;
                  _loc11_.y = 142;
                  break;
               case 5:
                  _loc11_.x = 125;
                  _loc11_.y = 175;
                  break;
               case 4:
                  _loc11_.x = 20;
                  _loc11_.y = 241;
                  break;
               case 3:
                  _loc11_.x = 142;
                  _loc11_.y = 306;
                  break;
               case 2:
                  _loc11_.x = 282;
                  _loc11_.y = 268;
                  break;
               case 1:
                  _loc11_.x = 510;
                  _loc11_.y = 276;
                  break;
               case 0:
                  _loc11_.x = 648;
                  _loc11_.y = 214;
            }
            _loc2_++;
         }
         this._upgradeLayer = new Sprite();
         this._upgradeLayer.x = 125;
         this._upgradeLayer.y = 380;
         this.addChild(this._upgradeLayer);
         var _loc3_:UISkin = UIManager.getUISkin("text_bg_17");
         _loc3_.setSize(430,36);
         this._upgradeLayer.addChild(_loc3_);
         var _loc4_:UISkin = UIManager.getUISkin("seaSoulText");
         _loc4_.x = 92;
         this._upgradeLayer.addChild(_loc4_);
         var _loc5_:UISkin = UIManager.getUISkin("seaSoulIcon");
         _loc5_.x = 240;
         this._upgradeLayer.addChild(_loc5_);
         this._seaSoulNum = new Label("",TextFormatLib.format_0xb3fcff_18px);
         this._seaSoulNum.x = 286;
         this._seaSoulNum.y = 2;
         this._upgradeLayer.addChild(this._seaSoulNum);
         this._upgradeLabel = new Label(Globalization.getString("seaSoul.19"),TextFormatLib.format_0x00FF00_14px);
         this._upgradeLabel.y = 350;
         this._upgradeLabel.width = 666;
         this._upgradeLabel.autoSize = "center";
         this.addChild(this._upgradeLabel);
         this._upgradeLabel.visible = false;
         this._refineBtn = new ImgButton(UIManager.getMultiUISkin("refineSeaSouBtn"));
         this._refineBtn.x = 210;
         this._refineBtn.y = 425;
         this.addChild(this._refineBtn);
         this._refineBtn.addEventListener(MouseEvent.CLICK,this.onRefineClick);
         var _loc6_:Array = SeaSoulManager.getSeaSoulNeedItem();
         var _loc7_:int = int(_loc6_.length);
         var _loc8_:String = "";
         _loc2_ = 0;
         while(_loc2_ < _loc7_)
         {
            _loc8_ += MessageReceive.getItemColorName(_loc6_[_loc2_].tempId) + "*" + _loc6_[_loc2_].num + "，";
            _loc2_++;
         }
         this._refineBtn.setToolTip(StringUtil.substitute(Globalization.getString("seaSoul.26"),_loc8_));
         this._refineMoreBtn = new ImgButton(UIManager.getMultiUISkin("refineSeaSouMoreBtn"));
         this._refineMoreBtn.x = 370;
         this._refineMoreBtn.y = 425;
         this.addChild(this._refineMoreBtn);
         this._refineMoreBtn.addEventListener(MouseEvent.CLICK,this.onRefineClick);
         this._refineMoreBtn.setToolTip(StringUtil.substitute(Globalization.getString("seaSoul.26"),_loc8_));
         var _loc9_:int = int(XmlManager.getXml("seaSoul").seaSoul.@top);
         var _loc10_:Label = new Label("",TextFormatLib.format_0xFFFFFF_14px);
         _loc10_.x = 260;
         _loc10_.y = 480;
         _loc10_.htmlText = StringUtil.substitute(Globalization.getString("seaSoul.40"),_loc9_);
         this.addChild(_loc10_);
         this.playTimer = new Timer(1000);
         this.playTimer.addEventListener(TimerEvent.TIMER,this.onTimerHandler);
      }
      
      private function onRefineClick(param1:MouseEvent) : void
      {
         var _loc4_:RefineSelectWin = null;
         var _loc2_:ImgButton = param1.target as ImgButton;
         if(!_loc2_)
         {
            return;
         }
         var _loc3_:int = 1;
         switch(_loc2_)
         {
            case this._refineBtn:
               _loc3_ = 1;
               this.refineHandler && this.refineHandler(_loc3_);
               break;
            case this._refineMoreBtn:
               _loc4_ = new RefineSelectWin();
               PopUpCenter.addPopUp(RefineSelectWin.NAME,_loc4_,true,true);
               _loc4_.confirmHandler = this.moreRefineHandler;
         }
      }
      
      private function moreRefineHandler(param1:int) : void
      {
         this.refineHandler && this.refineHandler(param1);
      }
      
      private function onStarClick(param1:MouseEvent) : void
      {
         var _loc2_:StarfishItemMc = param1.target as StarfishItemMc;
         this.upgradeHandler && this.upgradeHandler(_loc2_.id);
      }
      
      public function onTimerHandler(param1:TimerEvent) : void
      {
         var _loc5_:PalaceBigInfo = null;
         var _loc6_:int = 0;
         this._upgradeLabel.visible = MainData.getInstance().seaSoulData.canUpgradeBigPalace;
         this.playTimer.stop();
         this._index = 0;
         var _loc2_:SeaSoulData = MainData.getInstance().seaSoulData;
         var _loc3_:int = _loc2_.curBigPalaceId;
         var _loc4_:PalaceInfo = SeaSoulManager.getPalaceInfoById(_loc2_.curPalaceId);
         if(!_loc4_)
         {
            _loc5_ = SeaSoulManager.getBigPalaceInfoById(_loc3_);
            _loc6_ = int(_loc5_.palaceIds[_loc5_.palaceIds.length - 1]);
            _loc4_ = SeaSoulManager.getPalaceInfoById(_loc6_);
         }
         this._starfishIds = _loc4_.starfishIds;
         this.playEffect(this._starfishIds[this._index]);
      }
      
      private function playEffect(param1:int) : void
      {
         var mc:StarfishItemMc = null;
         var starfishId:int = param1;
         mc = this._seaFishMcArr[this._index];
         TweenLite.to(mc,0.05,{"onComplete":function():void
         {
            var _loc1_:* = _index == 0 ? 2 : 0;
            mc.setData(MainData.getInstance().seaSoulData.curPalaceId,starfishId,_loc1_,false);
            if(_index + 1 < _seaFishMcArr.length)
            {
               var _loc3_:int = int(_index + 1);
               _index = _loc3_;
               playEffect(_starfishIds[_index]);
            }
            else
            {
               dispatchEvent(new Event(SeaSoulManager.END_PLAY));
            }
         }});
      }
      
      public function updateStarfish(param1:int, param2:int, param3:Boolean = false) : void
      {
         var _loc12_:PalaceBigInfo = null;
         var _loc13_:int = 0;
         var _loc14_:int = 0;
         var _loc15_:StarfishItemMc = null;
         var _loc16_:int = 0;
         var _loc17_:Array = null;
         var _loc4_:SeaSoulData = MainData.getInstance().seaSoulData;
         var _loc5_:int = _loc4_.curBigPalaceId;
         var _loc6_:PalaceInfo = SeaSoulManager.getPalaceInfoById(param2);
         if(!_loc6_)
         {
            _loc12_ = SeaSoulManager.getBigPalaceInfoById(_loc5_);
            _loc13_ = int(_loc12_.palaceIds[_loc12_.palaceIds.length - 1]);
            _loc6_ = SeaSoulManager.getPalaceInfoById(_loc13_);
         }
         var _loc7_:Array = _loc6_.starfishIds;
         var _loc8_:Boolean = _loc4_.openPalaceIds.indexOf(param2) != -1 ? true : false;
         var _loc9_:int = int(this._seaFishMcArr.length);
         var _loc10_:int = 0;
         var _loc11_:Boolean = false;
         while(_loc10_ < _loc9_)
         {
            _loc14_ = int(_loc7_[_loc10_]);
            _loc15_ = this._seaFishMcArr[_loc10_];
            _loc16_ = 0;
            if(param1 != _loc5_)
            {
               _loc16_ = 1;
            }
            else if(_loc8_ || param2 == 0)
            {
               _loc16_ = 1;
            }
            else
            {
               _loc17_ = _loc4_.openStarfishIds;
               if(_loc17_.indexOf(_loc14_) != -1)
               {
                  _loc16_ = 1;
                  if(_loc14_ == _loc17_[_loc17_.length - 1] && param3)
                  {
                     _loc11_ = true;
                  }
               }
               else if(_loc4_.curStarfishId == _loc14_)
               {
                  _loc16_ = 2;
               }
            }
            _loc15_.setData(param2,_loc14_,_loc16_,_loc11_);
            _loc10_++;
         }
         this._upgradeLabel.visible = _loc4_.canUpgradeBigPalace;
      }
      
      public function updateSeaSoulNum(param1:int) : void
      {
         this._seaSoulNum.text = String(param1);
      }
      
      public function graduallyLockStarfish() : void
      {
         var _loc3_:StarfishItemMc = null;
         this.dispatchEvent(new Event(SeaSoulManager.START_PLAY));
         var _loc1_:int = int(this._seaFishMcArr.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            _loc3_ = this._seaFishMcArr[_loc2_];
            _loc3_.updateStatus(1,true);
            _loc2_++;
         }
         this._upgradeLabel.visible = MainData.getInstance().seaSoulData.canUpgradeBigPalace;
         if(MainData.getInstance().seaSoulData.curPalaceId == 0)
         {
            this.dispatchEvent(new Event(SeaSoulManager.END_PLAY));
            return;
         }
         this.playTimer.start();
      }
   }
}

