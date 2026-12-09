package blacksmith.ui
{
   import blacksmith.manage.TreasureSmithManager;
   import blacksmith.xmlParser.EquipUpgradeManager;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.data.MainData;
   import game.events.PageNavigatorEvent;
   import game.items.ItemManager;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import mmo.ui.control.tab.TabButton;
   import mmo.utils.Guid;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class PreviewEqupmentGold extends UISprite
   {
      
      public static const lineNum:int = 8;
      
      public static const rowNum:int = 1;
      
      private var scrollPane:ScrollPane;
      
      private var paneCont:Sprite;
      
      private var tabsBox:UIBox;
      
      private var btn_page:PageNavigator;
      
      private var gps:Array;
      
      private var setectType:String = "";
      
      public function PreviewEqupmentGold()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.setSize(152,380);
         _loc1_.x = 6;
         addChild(_loc1_);
         this.tabsBox = new UIBox();
         this.tabsBox.lineMaxChildrenNumber = rowNum;
         this.tabsBox.rowMaxChildrenNumber = lineNum;
         this.tabsBox.leftSpace = 14;
         this.tabsBox.lineSpace = 2;
         this.tabsBox.topSpace = 8;
         addChild(this.tabsBox);
         this.gps = EquipUpgradeManager.instance.getTreeGoldGps();
         var _loc2_:int = int(this.gps.length);
         _loc1_ = UIManager.getUISkin("intro_small_bg");
         _loc1_.setSize(555,380);
         _loc1_.x = 164;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("split_small_ver");
         _loc1_.height = 374;
         _loc1_.y = 2;
         _loc1_.x = 322;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("split_small_ver");
         _loc1_.height = 374;
         _loc1_.y = 2;
         _loc1_.x = 696;
         addChild(_loc1_);
         var _loc3_:Label = new Label(Globalization.getString("equipUpgrade.25"),TextFormatLib.format_0xffed89_14px,[FilterLib.glow_0x272727]);
         _loc3_.autoSize = "center";
         _loc3_.x = 168;
         _loc3_.y = 4;
         _loc3_.width = 154;
         addChild(_loc3_);
         _loc3_ = new Label(Globalization.getString("equipUpgrade.26"),TextFormatLib.format_0xffed89_14px,[FilterLib.glow_0x272727]);
         _loc3_.autoSize = "center";
         _loc3_.x = 324;
         _loc3_.y = 4;
         _loc3_.width = 366;
         addChild(_loc3_);
         this.scrollPane = new ScrollPane(548,344);
         this.scrollPane.x = 168;
         this.scrollPane.y = 30;
         this.scrollPane.alwaysHideScrollBar = false;
         addChild(this.scrollPane);
         this.paneCont = new Sprite();
         this.scrollPane.addToPane(this.paneCont);
         this.btn_page = new PageNavigator();
         this.btn_page.init(1,Math.ceil(_loc2_ / (rowNum * lineNum)));
         this.btn_page.x = 24;
         this.btn_page.y = 350;
         addChild(this.btn_page);
         this.btn_page.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePageHandler);
         this.changePageHandler(new PageNavigatorEvent(PageNavigatorEvent.PAGE_CHANGE,1));
         var _loc4_:DisplayObject = this.tabsBox.getChildByName(this.gps[0]);
         _loc4_.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
      }
      
      private function changePageHandler(param1:PageNavigatorEvent) : void
      {
         var _loc5_:String = null;
         var _loc6_:TabButton = null;
         var _loc2_:uint = (param1.currentPage - 1) * rowNum * lineNum;
         var _loc3_:int = param1.currentPage * rowNum * lineNum;
         var _loc4_:String = Guid.getUID();
         this.tabsBox.clearAllChild(this.tabsBox);
         while(_loc2_ < _loc3_)
         {
            if(!this.gps[_loc2_])
            {
               break;
            }
            _loc5_ = this.getGpData(this.gps[_loc2_]);
            _loc6_ = new TabButton(_loc5_,UIManager.getMultiUISkin("button_prize"),_loc4_);
            _loc6_.offsetY = 8;
            _loc6_.normalTextFormat = _loc6_.checkTextFormat = TextFormatLib.format_0xffed89_14px;
            _loc6_.name = this.gps[_loc2_];
            if(this.setectType == this.gps[_loc2_])
            {
               _loc6_.isCheck = true;
            }
            this.tabsBox.addChild(_loc6_);
            _loc6_.addEventListener(MouseEvent.CLICK,this.clickTabHandler);
            _loc2_++;
         }
      }
      
      private function clickTabHandler(param1:MouseEvent) : void
      {
         var xml:XMLList = null;
         var len:int = 0;
         var i:uint = 0;
         var event:MouseEvent = param1;
         if(this.setectType == event.currentTarget.name)
         {
            return;
         }
         this.scrollPane.clearAllChild(this.paneCont);
         this.setectType = event.currentTarget.name;
         xml = XmlManager.getXml("equipment_up").children().(@type == setectType);
         len = xml.length();
         i = 0;
         while(i < len)
         {
            this.createLine(xml[i],i);
            i++;
         }
      }
      
      public function getGpData(param1:String) : String
      {
         var _loc2_:Array = param1.split("|");
         var _loc3_:String = "";
         switch(int(_loc2_[1]))
         {
            case 1:
               _loc3_ = Globalization.getString("equipUpgrade.17");
               break;
            case 2:
               _loc3_ = Globalization.getString("equipUpgrade.18");
               break;
            case 3:
               _loc3_ = Globalization.getString("equipUpgrade.39");
         }
         return StringUtil.substitute(Globalization.getString("equipUpgrade.16"),_loc2_[0],_loc3_);
      }
      
      private function createLine(param1:XML, param2:int) : void
      {
         var _loc18_:Array = null;
         var _loc19_:Slot = null;
         var _loc20_:Icon = null;
         var _loc21_:String = null;
         var _loc22_:int = 0;
         var _loc23_:TextFormat = null;
         var _loc24_:Label = null;
         var _loc25_:Label = null;
         var _loc26_:Label = null;
         var _loc3_:Sprite = new Sprite();
         _loc3_.y = 115 * param2;
         var _loc4_:Slot = new Slot();
         _loc4_.setItem(this.getTemp(param1.@srcItem));
         var _loc5_:Array = String(param1.@needItems).split(",");
         var _loc6_:int = int(_loc5_.length);
         var _loc7_:Label = new Label("",TextFormatLib.format_0x00FF00_12px);
         _loc7_.x = 12;
         var _loc8_:int = int(param1.@srcItem);
         var _loc9_:int = int(MainData.getInstance().bagData.getNumItemByItemTemplate(_loc8_));
         _loc9_ = _loc9_ + TreasureSmithManager.getHerosEquipmentNumByTempId(_loc8_);
         _loc7_.htmlText = StringUtil.substitute(Globalization.getString("equipUpgrade.32"),_loc9_);
         _loc3_.addChild(_loc7_);
         var _loc10_:UISkin = UIManager.getUISkin("arrow_left2");
         _loc10_.x = 60;
         _loc3_.addChild(_loc10_);
         var _loc11_:Slot = new Slot();
         _loc11_.setItem(this.getTemp(param1.@aimItem));
         _loc4_.x = 12;
         _loc11_.x = 102;
         _loc3_.addChild(_loc4_);
         _loc3_.addChild(_loc11_);
         var _loc12_:Label = new Label("",TextFormatLib.format_0x00FF00_12px);
         _loc12_.x = 98;
         var _loc13_:int = int(param1.@aimItem);
         var _loc14_:int = int(MainData.getInstance().bagData.getNumItemByItemTemplate(_loc13_));
         _loc14_ = _loc14_ + TreasureSmithManager.getHerosEquipmentNumByTempId(_loc13_);
         _loc12_.htmlText = StringUtil.substitute(Globalization.getString("equipUpgrade.32"),_loc14_);
         _loc3_.addChild(_loc12_);
         if(_loc6_ > 5)
         {
            _loc4_.y = _loc11_.y = 76;
            _loc12_.y = 125;
            _loc7_.y = 125;
            _loc10_.y = 90;
         }
         else
         {
            _loc4_.y = _loc11_.y = 16;
            _loc7_.y = 65;
            _loc12_.y = 65;
            _loc10_.y = 30;
         }
         var _loc15_:UISkin = UIManager.getUISkin("text_bg_8");
         _loc15_.setSize(362,28);
         _loc15_.y = 60;
         _loc15_.x = 160;
         _loc3_.addChild(_loc15_);
         var _loc16_:Label = new Label(Globalization.getString("equipUpgrade.31"),TextFormatLib.format_0x00FF00_12px);
         _loc16_.x = 160;
         _loc16_.y = 65;
         _loc3_.addChild(_loc16_);
         var _loc17_:uint = 0;
         while(_loc17_ < _loc6_)
         {
            if(_loc17_ > 4)
            {
               _loc18_ = String(_loc5_[_loc17_]).split("|");
               _loc19_ = new Slot();
               _loc19_.setItem(this.getTemp(_loc18_[0],_loc18_[1]));
               _loc19_.x = 197;
               _loc19_.y = 9 + 90;
               _loc3_.addChild(_loc19_);
               _loc20_ = new Icon();
               _loc21_ = ItemManager.getInstance().getItemTemplate(_loc18_[0]).smallSmallitem;
               _loc20_.setData(UrlManager.getItemImgUrl(_loc21_));
               _loc20_.x = 197;
               _loc20_.y = 62 + 90;
               _loc3_.addChild(_loc20_);
               _loc22_ = int(MainData.getInstance().bagData.userBag.numItems(_loc18_[0]));
               _loc23_ = _loc22_ >= _loc18_[1] ? TextFormatLib.format_0x00FF00_12px : TextFormatLib.format_0xFF0000_12px;
               _loc24_ = new Label(_loc22_.toString(),_loc23_);
               _loc24_.x = _loc20_.x + 25;
               _loc24_.y = 65 + 90;
               _loc3_.addChild(_loc24_);
            }
            else
            {
               _loc18_ = String(_loc5_[_loc17_]).split("|");
               _loc19_ = new Slot();
               _loc19_.setItem(this.getTemp(_loc18_[0],_loc18_[1]));
               _loc19_.x = 197 + 68 * _loc17_;
               _loc19_.y = 9;
               _loc3_.addChild(_loc19_);
               _loc20_ = new Icon();
               _loc21_ = ItemManager.getInstance().getItemTemplate(_loc18_[0]).smallSmallitem;
               _loc20_.setData(UrlManager.getItemImgUrl(_loc21_));
               _loc20_.x = 197 + 68 * _loc17_;
               _loc20_.y = 62;
               _loc3_.addChild(_loc20_);
               _loc22_ = int(MainData.getInstance().bagData.userBag.numItems(_loc18_[0]));
               _loc23_ = _loc22_ >= _loc18_[1] ? TextFormatLib.format_0x00FF00_12px : TextFormatLib.format_0xFF0000_12px;
               _loc24_ = new Label(_loc22_.toString(),_loc23_);
               _loc24_.x = _loc20_.x + 25;
               _loc24_.y = 65;
               _loc3_.addChild(_loc24_);
            }
            _loc17_++;
         }
         if(_loc6_ > 5)
         {
            _loc25_ = this.createKeyValueLabel(_loc3_,Globalization.getString("equipUpgrade.23"),198,180,70);
            _loc25_.text = param1.@costBelly;
            _loc26_ = this.createKeyValueLabel(_loc3_,Globalization.getString("equipUpgrade.24"),338,180,38);
            _loc26_.text = param1.@costSoul;
            _loc15_ = UIManager.getUISkin("purpleSoul");
            _loc15_.x = 440;
            _loc15_.y = 178;
            _loc3_.addChild(_loc15_);
            _loc15_ = UIManager.getUISkin("splite_small_hor");
            _loc15_.width = 600;
            _loc15_.y = 205;
            _loc3_.addChild(_loc15_);
         }
         else
         {
            _loc25_ = this.createKeyValueLabel(_loc3_,Globalization.getString("equipUpgrade.23"),198,90,70);
            _loc25_.text = param1.@costBelly;
            _loc26_ = this.createKeyValueLabel(_loc3_,Globalization.getString("equipUpgrade.24"),338,90,38);
            _loc26_.text = param1.@costSoul;
            _loc15_ = UIManager.getUISkin("purpleSoul");
            _loc15_.x = 440;
            _loc15_.y = 88;
            _loc3_.addChild(_loc15_);
            _loc15_ = UIManager.getUISkin("splite_small_hor");
            _loc15_.width = 600;
            _loc15_.y = 115;
            _loc3_.addChild(_loc15_);
         }
         this.paneCont.addChild(_loc3_);
      }
      
      public function createKeyValueLabel(param1:Sprite, param2:String, param3:Number, param4:Number, param5:Number, param6:String = "train_bg") : Label
      {
         var _loc7_:UISkin = UIManager.getUISkin(param6);
         _loc7_.setSize(130,24);
         _loc7_.x = param3;
         _loc7_.y = param4;
         param1.addChild(_loc7_);
         var _loc8_:Label = new Label(param2,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc8_.x = param3 + 6;
         _loc8_.y = param4 + 2;
         param1.addChild(_loc8_);
         var _loc9_:Label = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc9_.autoSize = "center";
         _loc9_.x = param3 + 62;
         _loc9_.y = param4 + 2;
         _loc9_.width = param5;
         param1.addChild(_loc9_);
         return _loc9_;
      }
      
      private function getTemp(param1:int, param2:int = 1) : SlotTemplete
      {
         var _loc3_:SlotTemplete = new SlotTemplete();
         _loc3_.tempID = param1;
         _loc3_.num = param2;
         return _loc3_;
      }
   }
}

