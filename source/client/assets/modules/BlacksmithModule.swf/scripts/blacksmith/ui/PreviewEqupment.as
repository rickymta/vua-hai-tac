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
   
   public class PreviewEqupment extends UISprite
   {
      
      public static const lineNum:int = 8;
      
      public static const rowNum:int = 1;
      
      private var scrollPane:ScrollPane;
      
      private var paneCont:Sprite;
      
      private var tabsBox:UIBox;
      
      private var btn_page:PageNavigator;
      
      private var gps:Array;
      
      private var setectType:String = "";
      
      public function PreviewEqupment()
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
         this.gps = EquipUpgradeManager.instance.getTreeGps();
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
            if(String(this.gps[_loc2_]).split("|")[0] <= 115)
            {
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
            }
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
         }
         return StringUtil.substitute(Globalization.getString("equipUpgrade.16"),_loc2_[0],_loc3_);
      }
      
      private function createLine(param1:XML, param2:int) : void
      {
         var _loc20_:Array = null;
         var _loc21_:Slot = null;
         var _loc22_:Icon = null;
         var _loc23_:String = null;
         var _loc24_:int = 0;
         var _loc25_:TextFormat = null;
         var _loc26_:Label = null;
         var _loc3_:Sprite = new Sprite();
         _loc3_.y = 115 * param2;
         var _loc4_:Slot = new Slot();
         _loc4_.setItem(this.getTemp(param1.@srcItem));
         var _loc5_:Label = new Label("",TextFormatLib.format_0x00FF00_12px);
         _loc5_.x = 12;
         _loc5_.y = 65;
         var _loc6_:int = int(param1.@srcItem);
         var _loc7_:int = int(MainData.getInstance().bagData.getNumItemByItemTemplate(_loc6_));
         _loc7_ = _loc7_ + TreasureSmithManager.getHerosEquipmentNumByTempId(_loc6_);
         _loc5_.htmlText = StringUtil.substitute(Globalization.getString("equipUpgrade.32"),_loc7_);
         _loc3_.addChild(_loc5_);
         var _loc8_:UISkin = UIManager.getUISkin("arrow_left2");
         _loc8_.x = 60;
         _loc8_.y = 30;
         _loc3_.addChild(_loc8_);
         var _loc9_:Slot = new Slot();
         _loc9_.setItem(this.getTemp(param1.@aimItem));
         _loc4_.y = _loc9_.y = 16;
         _loc4_.x = 12;
         _loc9_.x = 102;
         _loc3_.addChild(_loc4_);
         _loc3_.addChild(_loc9_);
         var _loc10_:Label = new Label("",TextFormatLib.format_0x00FF00_12px);
         _loc10_.x = 98;
         _loc10_.y = 65;
         var _loc11_:int = int(param1.@aimItem);
         var _loc12_:int = int(MainData.getInstance().bagData.getNumItemByItemTemplate(_loc11_));
         _loc12_ = _loc12_ + TreasureSmithManager.getHerosEquipmentNumByTempId(_loc11_);
         _loc10_.htmlText = StringUtil.substitute(Globalization.getString("equipUpgrade.32"),_loc12_);
         _loc3_.addChild(_loc10_);
         var _loc13_:UISkin = UIManager.getUISkin("text_bg_8");
         _loc13_.setSize(362,28);
         _loc13_.y = 60;
         _loc13_.x = 160;
         _loc3_.addChild(_loc13_);
         var _loc14_:Label = new Label(Globalization.getString("equipUpgrade.31"),TextFormatLib.format_0x00FF00_12px);
         _loc14_.x = 160;
         _loc14_.y = 65;
         _loc3_.addChild(_loc14_);
         var _loc15_:Array = String(param1.@needItems).split(",");
         var _loc16_:int = int(_loc15_.length);
         var _loc17_:uint = 0;
         while(_loc17_ < _loc16_)
         {
            _loc20_ = String(_loc15_[_loc17_]).split("|");
            _loc21_ = new Slot();
            _loc21_.setItem(this.getTemp(_loc20_[0],_loc20_[1]));
            _loc21_.x = 197 + 68 * _loc17_;
            _loc21_.y = 9;
            _loc3_.addChild(_loc21_);
            _loc22_ = new Icon();
            _loc23_ = ItemManager.getInstance().getItemTemplate(_loc20_[0]).smallSmallitem;
            _loc22_.setData(UrlManager.getItemImgUrl(_loc23_));
            _loc22_.x = 197 + 68 * _loc17_;
            _loc22_.y = 62;
            _loc3_.addChild(_loc22_);
            _loc24_ = int(MainData.getInstance().bagData.userBag.numItems(_loc20_[0]));
            _loc25_ = _loc24_ >= _loc20_[1] ? TextFormatLib.format_0x00FF00_12px : TextFormatLib.format_0xFF0000_12px;
            _loc26_ = new Label(_loc24_.toString(),_loc25_);
            _loc26_.x = _loc22_.x + 25;
            _loc26_.y = 65;
            _loc3_.addChild(_loc26_);
            _loc17_++;
         }
         var _loc18_:Label = this.createKeyValueLabel(_loc3_,Globalization.getString("equipUpgrade.23"),198,90,70);
         _loc18_.text = param1.@costBelly;
         var _loc19_:Label = this.createKeyValueLabel(_loc3_,Globalization.getString("equipUpgrade.24"),338,90,38);
         _loc19_.text = param1.@costSoul;
         _loc13_ = UIManager.getUISkin("purpleSoul");
         _loc13_.x = 440;
         _loc13_.y = 88;
         _loc3_.addChild(_loc13_);
         _loc13_ = UIManager.getUISkin("splite_small_hor");
         _loc13_.width = 529;
         _loc13_.y = 115;
         _loc3_.addChild(_loc13_);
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

