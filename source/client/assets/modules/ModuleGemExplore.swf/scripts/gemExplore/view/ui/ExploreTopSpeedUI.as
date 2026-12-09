package gemExplore.view.ui
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import gemExplore.view.ExploreTopSpeedWindow;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.CheckBox;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.comboBox.ComboBox;
   import mmo.ui.control.label.Label;
   import mmo.ui.event.ButtonEvent;
   import mmo.ui.event.ComboBoxEvent;
   import mx.utils.StringUtil;
   import util.ChineseString;
   import util.Globalization;
   
   public class ExploreTopSpeedUI extends UISprite
   {
      
      public static const SAVE_EVENT:String = "saveEvent";
      
      public static const CLOSE_EVENT:String = "closeEvent";
      
      public static const TOPSPEEDEXPLORE_EVENT:String = "topSpeedExploreEvent";
      
      private static const WIDTH:int = 300;
      
      private static const HEIGHT:int = 240;
      
      private var _saveBtn:Button;
      
      private var _closeBtn:Button;
      
      public var autoTransferCheckBox:CheckBox;
      
      public var pauseCheck:CheckBox;
      
      private var _sixStarBox:CheckBox;
      
      public var fiveStarBox:CheckBox;
      
      private var _selectBellyBox:ComboBox;
      
      private var _topSpeedBtn:ImgButton;
      
      private var _vipIcon:UISkin;
      
      private var _filter:Array = [FilterLib.enbaleFilter];
      
      public var isAutoChange:Boolean = false;
      
      public var index:int = 0;
      
      public var selectedStar:int = 0;
      
      private var _sixStarIsCheck:Boolean = true;
      
      private var _fiveStarIsCheck:Boolean = false;
      
      public function ExploreTopSpeedUI()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.setSize(WIDTH,HEIGHT);
         this.addChild(_loc1_);
         this._saveBtn = new Button(Globalization.getString("explore.52"),null,70,UIManager.getMultiUISkin("btn_topMenu"));
         this._saveBtn.setTextOffset(0,-2);
         this.addChild(this._saveBtn);
         this._saveBtn.x = (WIDTH - this._saveBtn.width >> 1) - 45;
         this._saveBtn.y = HEIGHT + 4;
         this._saveBtn.addEventListener(MouseEvent.CLICK,this.onSave);
         this._closeBtn = new Button(Globalization.getString("explore.53"),null,70,UIManager.getMultiUISkin("btn_topMenu"));
         this._closeBtn.setTextOffset(0,-2);
         this._closeBtn.x = (WIDTH - this._saveBtn.width >> 1) + 45;
         this._closeBtn.y = HEIGHT + 4;
         this.addChild(this._closeBtn);
         this._closeBtn.addEventListener(MouseEvent.CLICK,this.onClose);
         this.autoTransferCheckBox = new CheckBox(Globalization.getString("explore.54"),TextFormatLib.format_0xFFB932_14px_center);
         this.addChild(this.autoTransferCheckBox);
         this.autoTransferCheckBox.x = WIDTH - this.autoTransferCheckBox.width >> 1;
         this.autoTransferCheckBox.y = 10;
         this.autoTransferCheckBox.addEventListener(ButtonEvent.Button_Update,this.onUpdateAutoTransfer);
         var _loc2_:Label = new Label(Globalization.getString("explore.55") + "\n" + Globalization.getString("explore.56"),TextFormatLib.format_0xFFED89_12px_s);
         _loc2_.x = WIDTH - _loc2_.width >> 1;
         _loc2_.y = 30;
         this.addChild(_loc2_);
         this.pauseCheck = new CheckBox(Globalization.getString("explore.78"),TextFormatLib.format_0xFFB932_14px_center);
         this.addChild(this.pauseCheck);
         this.pauseCheck.x = WIDTH - this.pauseCheck.width >> 1;
         this.pauseCheck.y = 70;
         this.pauseCheck.addEventListener(ButtonEvent.Button_Update,this.onPauseClick);
         var _loc3_:Label = new Label(Globalization.getString("explore.79"),TextFormatLib.format_0xFFED89_12px_s);
         _loc3_.x = 75;
         _loc3_.y = 86;
         this.addChild(_loc3_);
         var _loc4_:Sprite = new Sprite();
         _loc4_.y = 126;
         this.addChild(_loc4_);
         var _loc5_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc5_.setSize(260,50);
         _loc5_.x = 20;
         _loc4_.addChild(_loc5_);
         var _loc6_:Label = new Label(Globalization.getString("explore.57"),TextFormatLib.format_0xFF0000_12px);
         _loc6_.x = 30;
         _loc6_.y = 3;
         _loc4_.addChild(_loc6_);
         var _loc7_:Sprite = new Sprite();
         _loc7_.x = 80;
         _loc7_.y = 27;
         _loc4_.addChild(_loc7_);
         _loc7_.addEventListener(MouseEvent.CLICK,this.onMaxStarClicked);
         this._sixStarBox = new CheckBox(Globalization.getString("explore.58"),TextFormatLib.format_0xE100FF_12px_s);
         _loc7_.addChild(this._sixStarBox);
         this._sixStarBox.isCheck = true;
         this._sixStarBox.mouseEnabled = false;
         this._sixStarBox.skinBox.filters = this._filter;
         var _loc8_:Sprite = new Sprite();
         _loc8_.x = 176;
         _loc8_.y = 27;
         _loc4_.addChild(_loc8_);
         _loc8_.addEventListener(MouseEvent.CLICK,this.onFiveStarSpriteClick);
         this.fiveStarBox = new CheckBox(Globalization.getString("explore.59"),TextFormatLib.format_0xFF0000_12px_s);
         _loc8_.addChild(this.fiveStarBox);
         this.fiveStarBox.addEventListener(ButtonEvent.Button_Update,this.onFiveStarSel);
         var _loc9_:Sprite = new Sprite();
         _loc9_.y = 175;
         this.addChild(_loc9_);
         var _loc10_:Label = new Label(Globalization.getString("explore.60"),TextFormatLib.format_0xFF0000_12px);
         _loc10_.x = 30;
         _loc10_.y = 3;
         _loc9_.addChild(_loc10_);
         this._selectBellyBox = new ComboBox(80);
         this._selectBellyBox.x = 55;
         this._selectBellyBox.y = 25;
         _loc9_.addChild(this._selectBellyBox);
         this._selectBellyBox.addEventListener(ComboBoxEvent.Item_Selected,this.selHandler);
         this._topSpeedBtn = new ImgButton(UIManager.getMultiUISkin("TopspeedExploreBtn"));
         this._topSpeedBtn.x = 190;
         this._topSpeedBtn.y = 6;
         this._topSpeedBtn.enabled = false;
         _loc9_.addChild(this._topSpeedBtn);
         this._topSpeedBtn.addEventListener(MouseEvent.CLICK,this.onTopSpeedExplore);
         this._vipIcon = UIManager.getUISkin("VIP5");
         _loc9_.addChild(this._vipIcon);
         this._vipIcon.x = 190;
         this._vipIcon.y = 6;
         this._vipIcon.visible = false;
      }
      
      private function onPauseClick(param1:Event) : void
      {
         var _loc2_:CheckBox = param1.target as CheckBox;
         ExploreTopSpeedWindow.newSetArray[2] = _loc2_.isCheck ? 1 : 0;
      }
      
      private function onSave(param1:MouseEvent) : void
      {
         this.dispatchEvent(new Event(SAVE_EVENT));
      }
      
      private function onClose(param1:MouseEvent) : void
      {
         this.dispatchEvent(new Event(CLOSE_EVENT));
      }
      
      private function onUpdateAutoTransfer(param1:Event) : void
      {
         this.isAutoChange = (param1.target as CheckBox).isCheck;
         if(this._topSpeedBtn)
         {
            this._topSpeedBtn.enabled = this.isAutoChange && MainData.getInstance().userData.vip >= this.getNeedVipLevelID();
            if(this._selectBellyBox)
            {
               this._selectBellyBox.mouseChildren = this._selectBellyBox.mouseEnabled = this._topSpeedBtn.enabled;
            }
         }
         if(!this.isAutoChange)
         {
            if(this.fiveStarBox)
            {
               this.fiveStarBox.isCheck = true;
            }
         }
         if(this.fiveStarBox)
         {
            this.fiveStarBox.skinBox.filters = this.isAutoChange ? [] : this._filter;
            this.fiveStarBox.mouseEnabled = this.isAutoChange;
         }
         ExploreTopSpeedWindow.newSetArray[0] = this.isAutoChange ? 1 : 0;
      }
      
      private function selHandler(param1:Event) : void
      {
         var _loc2_:ComboBox = param1.target as ComboBox;
         if(this.index == 0)
         {
            this.index = _loc2_.selectedIndex;
            ExploreTopSpeedWindow.isNormalSave = true;
         }
         else if(this.index == _loc2_.selectedIndex)
         {
            ExploreTopSpeedWindow.isNormalSave = true;
         }
         else
         {
            this.index = _loc2_.selectedIndex;
            ExploreTopSpeedWindow.isNormalSave = false;
         }
      }
      
      private function onMaxStarClicked(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("explore.76")});
      }
      
      private function onFiveStarSpriteClick(param1:MouseEvent) : void
      {
         if(this.isAutoChange)
         {
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("explore.75")});
      }
      
      private function onFiveStarSel(param1:Event) : void
      {
         this._fiveStarIsCheck = (param1.target as CheckBox).isCheck;
         if(!this._sixStarIsCheck && !this._fiveStarIsCheck)
         {
            this.selectedStar = 0;
            return;
         }
         this.selectedStar = this._fiveStarIsCheck ? 5 : 6;
         ExploreTopSpeedWindow.newSetArray[1] = this._fiveStarIsCheck ? 1 : 0;
      }
      
      private function onTopSpeedExplore(param1:MouseEvent) : void
      {
         var _loc2_:ImgButton = param1.target as ImgButton;
         if(!_loc2_ || !_loc2_.enabled || !_loc2_.visible)
         {
            return;
         }
         this.dispatchEvent(new Event(TOPSPEEDEXPLORE_EVENT));
      }
      
      public function updateView() : void
      {
         var _loc1_:int = int(ExploreTopSpeedWindow.SAVE_INFO[0]);
         if(_loc1_ == 0)
         {
            ExploreTopSpeedWindow.initSetArray = [0,1];
            ExploreTopSpeedWindow.newSetArray = [0,1];
         }
         else if(_loc1_ == 5)
         {
            ExploreTopSpeedWindow.initSetArray = [1,1];
            ExploreTopSpeedWindow.newSetArray = [1,1];
         }
         else if(_loc1_ == 6)
         {
            ExploreTopSpeedWindow.initSetArray = [1,0];
            ExploreTopSpeedWindow.newSetArray = [1,0];
         }
         ExploreTopSpeedWindow.initSetArray[2] = ExploreTopSpeedWindow.SAVE_INFO[2];
         ExploreTopSpeedWindow.newSetArray[2] = ExploreTopSpeedWindow.SAVE_INFO[2];
         this.pauseCheck.isCheck = ExploreTopSpeedWindow.newSetArray[2] == 1;
         this.autoTransferCheckBox.isCheck = ExploreTopSpeedWindow.newSetArray[0] == 1;
         this.fiveStarBox.isCheck = ExploreTopSpeedWindow.newSetArray[1] == 1;
      }
      
      public function setExploreState(param1:Boolean = false) : void
      {
         if(param1)
         {
            this._topSpeedBtn.enabled = true;
            this._vipIcon.visible = false;
            this._topSpeedBtn.setToolTip(Globalization.getString("explore.61"));
         }
         else
         {
            this._topSpeedBtn.enabled = false;
            this._vipIcon.visible = true;
            this._topSpeedBtn.setToolTip(StringUtil.substitute(Globalization.getString("explore.62"),this.getNeedVipLevelID()));
         }
         if(this._selectBellyBox)
         {
            this._selectBellyBox.mouseChildren = this._selectBellyBox.mouseEnabled = this._topSpeedBtn.enabled;
         }
      }
      
      public function setSelectorView() : void
      {
         var _loc5_:Object = null;
         if(!this._selectBellyBox)
         {
            return;
         }
         var _loc1_:Array = ExploreTopSpeedWindow.bellyCollection.concat();
         if(_loc1_.length == 0)
         {
            return;
         }
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_.length)
         {
            _loc5_ = {};
            _loc5_.lbl = ChineseString.desNumbyScale(int(_loc1_[_loc2_]));
            _loc1_[_loc2_] = _loc5_;
            _loc2_++;
         }
         this._selectBellyBox.bind(_loc1_);
         var _loc3_:Array = ExploreTopSpeedWindow.SAVE_INFO;
         var _loc4_:int = ExploreTopSpeedWindow.bellyCollection.indexOf(ExploreTopSpeedWindow.SAVE_INFO[1]);
         this._selectBellyBox.selectedIndex = _loc4_ == -1 ? 0 : _loc4_;
      }
      
      private function getNeedVipLevelID() : int
      {
         var xml:XML = null;
         xml = XmlManager.vipConfing.vip.(@exploreLimit == 1)[0];
         return xml.@level;
      }
   }
}

