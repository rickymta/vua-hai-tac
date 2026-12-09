package title.view
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.affix.AffixManager;
   import game.xmlParsers.affix.IAffix;
   import game.xmlParsers.user.TitleData;
   import game.xmlParsers.user.TitleManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import mx.resources.ResourceManager;
   import util.Globalization;
   
   public class SearchTitleWindow extends PopUpWindow
   {
      
      public static const NAME:String = "SearchTitleWindow";
      
      public static const REMOVENAME:String = "REMOVENAME";
      
      private var sc:ScrollPane;
      
      private var sprite:Sprite;
      
      private var _visibleFouceSkin:Boolean = true;
      
      public var titleArr:Array = [];
      
      private var sc2:ScrollPane;
      
      private var propertySp:Sprite;
      
      private var txt_propertys:Label;
      
      private var line:UISkin;
      
      private var lbl_propertys:Label;
      
      private var lbl_unEquippropertys:Label;
      
      private var txt_unEquippropertys:Label;
      
      private var descriptionTF:Label;
      
      private var updateTitleBtn:Button;
      
      private var changeTitleBtn:Button;
      
      private var cancelBtn:Button;
      
      public var selectId:int;
      
      public var hasSelectID:int;
      
      public function SearchTitleWindow()
      {
         super(314,510);
         this.allowDrag = true;
         setTitleImageData(UIManager.getUISkin("titel_title").bitmapData);
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.x = 5;
         _loc1_.y = 5;
         _loc1_.width = 292;
         _loc1_.height = 233;
         pane.addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("group_bg");
         _loc2_.x = 5;
         _loc2_.y = 248;
         _loc2_.width = 292;
         _loc2_.height = 177;
         pane.addChild(_loc2_);
         this.sc = new ScrollPane(285,215);
         this.sc.x = 5;
         this.sc.y = 15;
         pane.addChild(this.sc);
         this.sprite = new Sprite();
         this.sc.addToPane(this.sprite);
         this.sc2 = new ScrollPane(285,152);
         this.sc2.x = 5;
         this.sc2.y = 288;
         this.sc2.alwaysHideScrollBar = false;
         addChild(this.sc2);
         this.propertySp = new Sprite();
         this.propertySp.x = 5;
         this.sc2.addToPane(this.propertySp);
         this.lbl_propertys = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727],false);
         this.lbl_unEquippropertys = new Label(Globalization.getString("Title.37"),TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727],false);
         var _loc3_:TextFormat = TextFormatLib.format_0xFFB932_12px;
         _loc3_.leading = 10;
         this.txt_propertys = new Label("",_loc3_,[FilterLib.glow_0x272727],false);
         this.txt_unEquippropertys = new Label("",_loc3_,[FilterLib.glow_0x272727],false);
         _loc3_.leading = 0;
         this.txt_propertys.multiline = true;
         this.txt_unEquippropertys.multiline = true;
         this.lbl_propertys.x = 5;
         this.lbl_propertys.width = 250;
         this.txt_propertys.x = 5;
         this.txt_propertys.y = 20;
         this.lbl_unEquippropertys.x = 5;
         this.lbl_unEquippropertys.width = 250;
         this.txt_unEquippropertys.x = 5;
         this.txt_propertys.width = 250;
         this.txt_unEquippropertys.width = 250;
         this.propertySp.addChild(this.txt_propertys);
         this.propertySp.addChild(this.lbl_propertys);
         this.propertySp.addChild(this.txt_unEquippropertys);
         this.propertySp.addChild(this.lbl_unEquippropertys);
         this.lbl_propertys.visible = this.lbl_unEquippropertys.visible = false;
         this.line = UIManager.getUISkin("split_line");
         this.line.width = 250;
         this.line.x = 5;
         this.line.visible = false;
         this.propertySp.addChild(this.line);
         this.descriptionTF = new Label("",TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727],false);
         this.descriptionTF.multiline = true;
         this.descriptionTF.wordWrap = true;
         this.descriptionTF.x = 5;
         this.descriptionTF.width = 264;
         this.propertySp.addChild(this.descriptionTF);
         this.sc2.updateUI();
         this.updateTitleBtn = new Button(ResourceManager.getInstance().getString("Globalization","Title.7"),null,80);
         this.updateTitleBtn.x = 20;
         this.updateTitleBtn.y = 434;
         pane.addChild(this.updateTitleBtn);
         this.updateTitleBtn.setToolTip(Globalization.getString("expeditionWorld.122"));
         this.updateTitleBtn.addEventListener(MouseEvent.CLICK,this.updateBtnClickHandler);
         this.changeTitleBtn = new Button(Globalization.getString("expeditionWorld.123"),null,80);
         this.changeTitleBtn.x = 110;
         this.changeTitleBtn.y = 434;
         pane.addChild(this.changeTitleBtn);
         this.changeTitleBtn.addEventListener(MouseEvent.CLICK,this.changeTitleBtnClickHandler);
         this.cancelBtn = new Button(ResourceManager.getInstance().getString("Globalization","Title.8"),null,80);
         this.cancelBtn.x = 200;
         this.cancelBtn.y = 434;
         this.cancelBtn.addEventListener(MouseEvent.CLICK,this.onCloseHandler);
         pane.addChild(this.cancelBtn);
      }
      
      private function changeTitleBtnClickHandler(param1:MouseEvent) : void
      {
         if(this.selectId == 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Title.41"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(this.selectId == MainData.getInstance().userData.show_title_id)
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_ACHIEVEMENTS_SETUSERSHOWTITLEID,0);
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_ACHIEVEMENTS_SETUSERSHOWTITLEID,this.selectId);
         }
      }
      
      private function updateBtnClickHandler(param1:MouseEvent) : void
      {
         if(this.selectId == 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Title.41"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(this.selectId == this.hasSelectID)
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_DELETE_TITLE);
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_SET_TITEL,this.selectId);
         }
      }
      
      private function onCloseHandler(param1:MouseEvent) : void
      {
         this.close();
      }
      
      override public function dispose() : void
      {
         dispatchEvent(new Event(REMOVENAME));
         super.dispose();
      }
      
      public function addToGp(param1:String, param2:String, param3:Object) : SearchTitleItem
      {
         var _loc4_:SearchTitleItem = new SearchTitleItem();
         _loc4_.data = param3;
         _loc4_.titleId = int(param2);
         _loc4_.addEventListener(MouseEvent.CLICK,this.onNodeClick);
         _loc4_.addEventListener(MouseEvent.ROLL_OVER,this.mouseOver);
         _loc4_.addEventListener(MouseEvent.ROLL_OUT,this.mouseOut);
         return _loc4_;
      }
      
      public function setData(param1:int) : void
      {
         this.hasSelectID = param1;
         if(this.hasSelectID != this.selectId)
         {
            this.updateTitleBtn.text = ResourceManager.getInstance().getString("Globalization","Title.16");
         }
         else
         {
            this.updateTitleBtn.text = ResourceManager.getInstance().getString("Globalization","Title.17");
         }
         if(MainData.getInstance().userData.show_title_id == this.selectId)
         {
            this.changeTitleBtn.text = Globalization.getString("expeditionWorld.124");
         }
         else
         {
            this.changeTitleBtn.text = Globalization.getString("expeditionWorld.123");
         }
      }
      
      private function mouseOut(param1:MouseEvent) : void
      {
         SearchTitleItem(param1.currentTarget).focusSkin.visible = false;
      }
      
      private function mouseOver(param1:MouseEvent) : void
      {
         SearchTitleItem(param1.currentTarget).focusSkin.visible = true;
      }
      
      private function onNodeClick(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         var _loc9_:IAffix = null;
         this.selectId = int(SearchTitleItem(param1.currentTarget).titleId);
         if(this.hasSelectID != this.selectId)
         {
            this.updateTitleBtn.text = ResourceManager.getInstance().getString("Globalization","Title.16");
         }
         else
         {
            this.updateTitleBtn.text = ResourceManager.getInstance().getString("Globalization","Title.17");
         }
         if(MainData.getInstance().userData.show_title_id == this.selectId)
         {
            this.changeTitleBtn.text = Globalization.getString("expeditionWorld.124");
         }
         else
         {
            this.changeTitleBtn.text = Globalization.getString("expeditionWorld.123");
         }
         _loc2_ = 0;
         while(_loc2_ < this.titleArr.length)
         {
            SearchTitleItem(this.titleArr[_loc2_]).selectUISkin.visible = false;
            _loc2_++;
         }
         SearchTitleItem(param1.currentTarget).selectUISkin.visible = true;
         var _loc3_:TitleData = TitleManager.getInstance().getTitleNameByID(int(SearchTitleItem(param1.currentTarget).titleId));
         this.updateTitleBtn.enabled = true;
         this.changeTitleBtn.enabled = true;
         this.descriptionTF.visible = true;
         var _loc4_:Array = _loc3_.propertiesAddValues;
         var _loc5_:Array = _loc3_.unEquipPropertiesAddValues;
         var _loc6_:int = int(_loc4_.length);
         var _loc7_:String = "";
         var _loc8_:String = "";
         _loc2_ = 0;
         while(_loc2_ < _loc6_)
         {
            _loc9_ = AffixManager.creatAffix(_loc4_[_loc2_].property,_loc4_[_loc2_].value);
            _loc7_ += _loc9_.print() + (_loc2_ % 2 == 0 ? "   " : "\n");
            _loc2_++;
         }
         _loc6_ = int(_loc5_.length);
         _loc2_ = 0;
         while(_loc2_ < _loc6_)
         {
            _loc9_ = AffixManager.creatAffix(_loc5_[_loc2_].property,_loc5_[_loc2_].value);
            _loc8_ += _loc9_.print() + (_loc2_ % 2 == 0 ? "   " : "\n");
            _loc2_++;
         }
         this.line.visible = _loc7_ != "" || _loc8_ != "";
         this.lbl_propertys.text = Globalization.getString("Title.36");
         this.lbl_propertys.visible = _loc7_ != "";
         this.lbl_unEquippropertys.text = Globalization.getString("Title.37");
         this.lbl_unEquippropertys.visible = _loc8_ != "";
         this.txt_propertys.htmlText = _loc7_;
         this.txt_propertys.height = this.txt_propertys.textHeight + 30;
         this.txt_unEquippropertys.htmlText = _loc8_;
         if(_loc8_ != "")
         {
            if(_loc7_ != "")
            {
               this.lbl_unEquippropertys.y = this.txt_propertys.textHeight + 30;
               this.txt_unEquippropertys.y = this.txt_propertys.textHeight + 50;
            }
            else
            {
               this.lbl_unEquippropertys.y = 0;
               this.txt_unEquippropertys.y = 20;
            }
         }
         if(_loc8_ == "")
         {
            this.descriptionTF.y = this.txt_propertys.y + this.txt_propertys.textHeight + 10;
         }
         else
         {
            this.descriptionTF.y = this.txt_unEquippropertys.y + this.txt_unEquippropertys.textHeight + 10;
         }
         this.line.y = this.descriptionTF.y - 2;
         this.descriptionTF.text = _loc3_.titleDes;
         this.descriptionTF.height = this.descriptionTF.textHeight + 10;
         this.sc2.updateUI();
      }
      
      override public function get height() : Number
      {
         return 510;
      }
      
      override public function get width() : Number
      {
         return 314;
      }
      
      override public function show(param1:Object) : void
      {
         var _loc3_:TitleData = null;
         var _loc6_:SearchTitleItem = null;
         var _loc2_:Array = param1.dataArr as Array;
         this.hasSelectID = param1.selectId;
         this.titleArr = [];
         if(_loc2_ == null)
         {
            return;
         }
         var _loc4_:int = int(_loc2_.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            _loc3_ = TitleManager.getInstance().getTitleNameByID(int(_loc2_[_loc5_].title_id));
            _loc6_ = SearchTitleItem(this.addToGp(_loc3_.titleType,"" + _loc3_.titleID,_loc3_.titleName));
            if(_loc3_.titleTime != "")
            {
               _loc6_.islimitTime(true);
            }
            if(_loc3_.titleUrl != "")
            {
               _loc6_.iseffecttitle(true);
            }
            if(_loc3_.propertiesAddValues.length)
            {
               _loc6_.hasProperty = true;
            }
            _loc6_.x = 10;
            _loc6_.y = 4 + _loc6_.height * _loc5_;
            this.titleArr.push(_loc6_);
            this.sprite.addChild(_loc6_);
            _loc5_ += 1;
         }
      }
   }
}

