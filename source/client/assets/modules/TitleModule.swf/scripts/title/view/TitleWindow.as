package title.view
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import flash.events.TimerEvent;
   import flash.text.TextField;
   import flash.text.TextFieldType;
   import flash.text.TextFormat;
   import flash.ui.Keyboard;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.affix.AffixManager;
   import game.xmlParsers.affix.IAffix;
   import game.xmlParsers.user.TitleData;
   import game.xmlParsers.user.TitleManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.ClassFactory;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.label.TxtLabel;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.tree.treeStyle2.Tree3;
   import mmo.ui.control.tree.treeStyle2.TreeGpNode3;
   import mmo.ui.control.tree.treeStyle2.TreeNode3;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.TreeEvent;
   import mx.resources.ResourceManager;
   import title.mediators.TitleMediator;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class TitleWindow extends PopUpWindow
   {
      
      public static const NAME:String = "TitleWindow";
      
      private var titleNameTF:Label;
      
      private var titleXingName:Label;
      
      private var descriptionTF:Label;
      
      private var updateTitleBtn:Button;
      
      private var changeTitleBtn:Button;
      
      private var cancelBtn:Button;
      
      private var timeTF:Label;
      
      private var tree:Tree3;
      
      private var timer:Timer;
      
      private var dic:Dictionary = new Dictionary();
      
      private var ungetName:String = "??????????";
      
      private var showUngetTitles:Dictionary;
      
      public var newNameTxt:TextField;
      
      private var nameTxtSkin:UISkin;
      
      private var searchBtn:Button;
      
      private var sc:ScrollPane;
      
      private var sprite:Sprite;
      
      public var searchTitleWin:SearchTitleWindow;
      
      private var selcetAll:Boolean;
      
      private var selectTitleID:int;
      
      private var propertySp:Sprite;
      
      private var sc2:ScrollPane;
      
      private var txt_propertys:Label;
      
      private var line:UISkin;
      
      private var lbl_propertys:Label;
      
      private var lbl_unEquippropertys:Label;
      
      private var txt_unEquippropertys:Label;
      
      private var allProperty:TreeGpNode3;
      
      public function TitleWindow()
      {
         var _loc5_:Label = null;
         super(314,595);
         this.allowDrag = true;
         this.showUngetTitles = new Dictionary();
         setTitleImageData(UIManager.getUISkin("titel_title").bitmapData);
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.x = 5;
         _loc1_.y = 90;
         _loc1_.width = 292;
         _loc1_.height = 233;
         pane.addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("group_bg");
         _loc2_.x = 5;
         _loc2_.y = 332;
         _loc2_.width = 292;
         _loc2_.height = 177;
         pane.addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("text_bg");
         _loc3_.x = 0;
         _loc3_.y = -5;
         _loc3_.width = 292;
         _loc3_.height = 60;
         pane.addChild(_loc3_);
         this.nameTxtSkin = UIManager.getUISkin("pane_normal");
         addChild(this.nameTxtSkin);
         this.newNameTxt = new TextField();
         this.newNameTxt.width = 150;
         this.newNameTxt.height = 24;
         this.newNameTxt.useRichTextClipboard = false;
         this.newNameTxt.type = TextFieldType.INPUT;
         this.newNameTxt.addEventListener(KeyboardEvent.KEY_UP,this.keyupHandler);
         this.newNameTxt.addEventListener(KeyboardEvent.KEY_DOWN,this.keydownHandler);
         this.newNameTxt.addEventListener(TextEvent.TEXT_INPUT,this.textInputHandler);
         var _loc4_:TextFormat = new TextFormat("Verdana",12,16759090);
         _loc4_.align = "center";
         this.newNameTxt.defaultTextFormat = _loc4_;
         this.newNameTxt.x = 36;
         this.newNameTxt.y = 100;
         this.newNameTxt.maxChars = 12;
         addChild(this.newNameTxt);
         this.nameTxtSkin.width = this.newNameTxt.width;
         this.nameTxtSkin.height = this.newNameTxt.height;
         this.nameTxtSkin.x = this.newNameTxt.x;
         this.nameTxtSkin.y = this.newNameTxt.y - 4;
         this.searchBtn = new Button(Globalization.getString("Title.42"),null,60,UIManager.getMultiUISkin("btn_topMenu"));
         this.searchBtn.x = 220;
         this.searchBtn.y = 95;
         addChild(this.searchBtn);
         this.searchBtn.addEventListener(MouseEvent.CLICK,this.searchHandler);
         _loc5_ = new Label(ResourceManager.getInstance().getString("Globalization","Title.4"),TextFormatLib.format_0x00FF00_14px,[FilterLib.glow_0x272727]);
         _loc5_.x = 15;
         _loc5_.y = 5;
         pane.addChild(_loc5_);
         this.titleNameTF = new Label(Globalization.getString("petRoom.10"),TextFormatLib.format_0xffed89_14px_center,[FilterLib.glow_0x272727],false);
         this.titleNameTF.x = 80;
         this.titleNameTF.y = 5;
         this.titleNameTF.width = 200;
         pane.addChild(this.titleNameTF);
         _loc5_ = new Label(Globalization.getString("expeditionWorld.127"),TextFormatLib.format_0x00FF00_14px,[FilterLib.glow_0x272727]);
         _loc5_.x = 15;
         _loc5_.y = 25;
         pane.addChild(_loc5_);
         this.titleXingName = new Label("",TextFormatLib.format_0xffed89_14px_center,[FilterLib.glow_0x272727],false);
         this.titleXingName.x = 80;
         this.titleXingName.y = 25;
         this.titleXingName.width = 200;
         pane.addChild(this.titleXingName);
         this.sc = new ScrollPane(285,180);
         this.sc.x = 5;
         this.sc.y = 130;
         pane.addChild(this.sc);
         this.allProperty = new TreeGpNode3();
         var _loc6_:Label = new TxtLabel(Globalization.getString("Title.40"),0,TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727],65280,65280,65280);
         _loc6_.x = this.allProperty.openBtn.width + 10;
         this.allProperty.addChild(_loc6_);
         this.allProperty.openBtn.visible = false;
         this.allProperty.closeBtn.visible = false;
         this.allProperty.x = 20;
         this.allProperty.y = 100;
         pane.addChild(this.allProperty);
         this.sprite = new Sprite();
         this.sc.addToPane(this.sprite);
         this.allProperty.addEventListener(MouseEvent.CLICK,this.clickAllPropertyShowHandler);
         this.tree = new Tree3(new ClassFactory(TreeGpNode3),new ClassFactory(TreeNode3),20,240);
         this.tree.x = 15;
         this.tree.canSelectGpBtn = false;
         this.sprite.addChild(this.tree);
         this.sc.updateUI();
         this.tree.addEventListener(TreeEvent.TreeItemNode_Click,this.onTreeClickHandler);
         this.sc2 = new ScrollPane(285,152);
         this.sc2.x = 5;
         this.sc2.y = 343;
         this.sc2.alwaysHideScrollBar = false;
         pane.addChild(this.sc2);
         this.propertySp = new Sprite();
         this.propertySp.x = 5;
         this.sc2.addToPane(this.propertySp);
         this.lbl_propertys = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727],false);
         this.lbl_unEquippropertys = new Label(Globalization.getString("Title.37"),TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727],false);
         var _loc7_:TextFormat = TextFormatLib.format_0xFFB932_12px;
         _loc7_.leading = 10;
         this.txt_propertys = new Label("",_loc7_,[FilterLib.glow_0x272727],false);
         this.txt_unEquippropertys = new Label("",_loc7_,[FilterLib.glow_0x272727],false);
         _loc7_.leading = 0;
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
         this.updateTitleBtn.y = 519;
         pane.addChild(this.updateTitleBtn);
         this.changeTitleBtn = new Button(Globalization.getString("expeditionWorld.123"),null,80);
         this.changeTitleBtn.x = 110;
         this.changeTitleBtn.y = 519;
         pane.addChild(this.changeTitleBtn);
         this.cancelBtn = new Button(ResourceManager.getInstance().getString("Globalization","Title.8"),null,80);
         this.cancelBtn.x = 200;
         this.cancelBtn.y = 519;
         this.cancelBtn.addEventListener(MouseEvent.CLICK,this.onCloseHandler);
         pane.addChild(this.cancelBtn);
         this.timeTF = new Label(ResourceManager.getInstance().getString("Globalization","Title.9"),TextFormatLib.format_0xFF0000_12px,[FilterLib.glow_0x272727]);
         this.timeTF.x = 90;
         this.timeTF.y = 520;
         this.timeTF.visible = false;
         pane.addChild(this.timeTF);
         AppFacade.instance.registerMediator(new TitleMediator(this));
         this.updateTitleBtn.addEventListener(MouseEvent.CLICK,this.updateBtnClickHandler);
         this.changeTitleBtn.addEventListener(MouseEvent.CLICK,this.changeBtnClickHandler);
         this.timer = new Timer(1000);
         this.timer.addEventListener(TimerEvent.TIMER,this.onTimerHandler);
      }
      
      private function searchHandler(param1:MouseEvent) : void
      {
         var _loc2_:String = this.newNameTxt.text.replace(/^\s*|\s*$/g,"");
         var _loc3_:Array = this.checkTitle(_loc2_);
         this.searchTitleWin = new SearchTitleWindow();
         this.searchTitleWin.addEventListener(SearchTitleWindow.REMOVENAME,this.removeHandler);
         PopUpCenter.addPopUp(SearchTitleWindow.NAME,this.searchTitleWin,true,true,{
            "dataArr":_loc3_,
            "selectId":this.selectTitleID
         });
      }
      
      private function removeHandler(param1:Event) : void
      {
         this.searchTitleWin = null;
      }
      
      private function checkTitle(param1:String) : Array
      {
         var xml:XML = null;
         var str:String = param1;
         var hasArr:Array = [];
         var getTitleList:Array = MainData.getInstance().titeList.getTitleList();
         var isBool:Boolean = false;
         var i:int = 0;
         while(i < getTitleList.length)
         {
            xml = XmlManager.titleXML.elements().(@titleID == getTitleList[i].title_id)[0];
            if(Boolean(String(xml.@titleName)) && String(xml.@titleName).indexOf(str) != -1)
            {
               hasArr.push(getTitleList[i]);
            }
            i++;
         }
         return hasArr;
      }
      
      private function textInputHandler(param1:TextEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:String = null;
         var _loc4_:String = null;
         var _loc5_:String = null;
         var _loc6_:RegExp = null;
         if(param1.text == "\n")
         {
            param1.preventDefault();
            param1.stopPropagation();
         }
         else
         {
            _loc2_ = this.newNameTxt.caretIndex;
            _loc3_ = "\n";
            _loc4_ = "";
            _loc5_ = param1.text;
            _loc6_ = new RegExp(_loc3_,"g");
            if(_loc6_.test(param1.text))
            {
               param1.preventDefault();
            }
            else
            {
               _loc3_ = "\r";
               _loc6_ = new RegExp(_loc3_,"g");
               if(_loc6_.test(param1.text))
               {
                  param1.preventDefault();
               }
            }
            this.newNameTxt.setSelection(_loc2_,_loc2_);
         }
      }
      
      private function keyupHandler(param1:KeyboardEvent) : void
      {
         param1.stopImmediatePropagation();
         if(param1.keyCode == Keyboard.ENTER)
         {
            return;
         }
      }
      
      private function keydownHandler(param1:KeyboardEvent) : void
      {
         param1.stopImmediatePropagation();
         if(param1.keyCode == Keyboard.ENTER)
         {
            return;
         }
      }
      
      private function clickAllPropertyShowHandler(param1:MouseEvent) : void
      {
         var _loc3_:Dictionary = null;
         var _loc4_:Array = null;
         var _loc6_:TitleData = null;
         var _loc9_:Number = NaN;
         var _loc11_:String = null;
         var _loc12_:int = 0;
         var _loc13_:String = null;
         var _loc14_:IAffix = null;
         if(this.selcetAll)
         {
            return;
         }
         this.selcetAll = true;
         this.tree.selectedNode.resetSelected();
         this.tree.closeAllGpNode();
         this.selectTitleID = 0;
         this.updateTitleBtn.enabled = false;
         this.changeTitleBtn.enabled = false;
         var _loc2_:Dictionary = MainData.getInstance().titeList.getAllAddValue();
         var _loc5_:int = int(MainData.getInstance().userData.title);
         if(_loc5_)
         {
            _loc6_ = TitleManager.getInstance().getTitleNameByID(_loc5_);
            _loc3_ = _loc6_.equipAddValues;
            _loc4_ = _loc6_.properties;
         }
         var _loc7_:Array = [];
         var _loc8_:String = "";
         var _loc10_:int = 0;
         for(_loc11_ in _loc2_)
         {
            _loc9_ = Boolean(_loc3_) && Boolean(_loc3_[_loc11_]) ? _loc2_[_loc11_] - _loc3_[_loc11_] : Number(_loc2_[_loc11_]);
            _loc14_ = AffixManager.creatAffix(int(_loc11_),_loc9_);
            if(_loc9_)
            {
               _loc8_ += _loc14_.print() + (_loc10_ % 2 == 0 ? "     " : "\n");
               _loc10_++;
            }
            if(Boolean(_loc3_) && Boolean(_loc3_[_loc11_]))
            {
               _loc14_.updateValue(_loc3_[_loc11_]);
               _loc7_[_loc4_.indexOf(_loc11_)] = _loc14_.print();
            }
         }
         _loc12_ = int(_loc7_.length);
         _loc13_ = "";
         _loc10_ = 0;
         while(_loc10_ < _loc12_)
         {
            _loc13_ += _loc7_[_loc10_] + (_loc10_ % 2 == 0 ? "     " : "\n");
            _loc10_++;
         }
         this.line.visible = false;
         this.descriptionTF.visible = false;
         this.lbl_propertys.text = Globalization.getString("Title.38");
         this.lbl_propertys.visible = _loc8_ != "";
         this.lbl_unEquippropertys.text = Globalization.getString("Title.39");
         this.lbl_unEquippropertys.visible = _loc3_ != null;
         this.txt_propertys.htmlText = _loc8_;
         this.txt_propertys.height = this.txt_propertys.textHeight + 50;
         this.txt_unEquippropertys.htmlText = _loc13_;
         if(_loc13_ != "")
         {
            if(_loc8_ != "")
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
      }
      
      private function onTimerHandler(param1:TimerEvent) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:int = 0;
         var _loc2_:Boolean = true;
         for(_loc3_ in this.dic)
         {
            --this.dic[_loc3_];
            if(this.dic[_loc3_] < 0)
            {
               this.tree.delAllById(_loc3_);
               delete this.dic[_loc3_];
            }
            _loc2_ = false;
         }
         if(_loc2_)
         {
            this.timer.stop();
         }
         if(this.tree.selectedNode != null)
         {
            _loc4_ = int(this.dic[int(this.tree.selectedNode.nodeId)]);
            _loc4_ = Math.abs(_loc4_);
            if(_loc4_ > 0)
            {
               this.timeTF.visible = true;
               this.timeTF.text = ResourceManager.getInstance().getString("Globalization","Title.10",[this.getTime(_loc4_ / 3600),this.getTime(_loc4_ / 60),this.getTime(_loc4_ % 60)]);
            }
            else
            {
               this.timeTF.visible = false;
            }
         }
      }
      
      private function getTime(param1:int) : String
      {
         if(param1 < 10)
         {
            return "0" + param1;
         }
         return "" + param1;
      }
      
      private function updateBtnClickHandler(param1:MouseEvent) : void
      {
         if(this.tree.selectedNode != null)
         {
            if(this.selectTitleID != int(this.tree.selectedNode.nodeId))
            {
               this.selectTitleID = int(this.tree.selectedNode.nodeId);
               AppFacade.instance.sendNotification(NoticeConst.CS_SET_TITEL,int(this.tree.selectedNode.nodeId));
            }
            else
            {
               AppFacade.instance.sendNotification(NoticeConst.CS_DELETE_TITLE);
            }
         }
      }
      
      private function changeBtnClickHandler(param1:MouseEvent) : void
      {
         if(this.tree.selectedNode != null)
         {
            if(MainData.getInstance().userData.show_title_id != int(this.tree.selectedNode.nodeId))
            {
               AppFacade.instance.sendNotification(NoticeConst.CS_ACHIEVEMENTS_SETUSERSHOWTITLEID,int(this.tree.selectedNode.nodeId));
            }
            else
            {
               AppFacade.instance.sendNotification(NoticeConst.CS_ACHIEVEMENTS_SETUSERSHOWTITLEID,0);
            }
         }
      }
      
      private function onTreeClickHandler(param1:TreeEvent) : void
      {
         var _loc9_:IAffix = null;
         this.selcetAll = false;
         if(this.tree.selectedNode != null)
         {
            if(this.selectTitleID != int(this.tree.selectedNode.nodeId))
            {
               this.updateTitleBtn.text = ResourceManager.getInstance().getString("Globalization","Title.16");
            }
            else
            {
               this.updateTitleBtn.text = ResourceManager.getInstance().getString("Globalization","Title.17");
            }
         }
         if(this.tree.selectedNode != null)
         {
            if(MainData.getInstance().userData.show_title_id != int(this.tree.selectedNode.nodeId))
            {
               this.changeTitleBtn.text = Globalization.getString("expeditionWorld.123");
            }
            else
            {
               this.changeTitleBtn.text = Globalization.getString("expeditionWorld.124");
            }
         }
         var _loc2_:TitleData = TitleManager.getInstance().getTitleNameByID(int(this.tree.selectedNode.nodeId));
         if(!this.tree.selectedNode.isGet)
         {
            this.line.visible = false;
            this.lbl_unEquippropertys.visible = false;
            this.lbl_propertys.visible = false;
            this.txt_propertys.text = "";
            this.txt_unEquippropertys.text = "";
            this.updateTitleBtn.enabled = false;
            this.changeTitleBtn.enabled = false;
            this.descriptionTF.visible = true;
            this.descriptionTF.y = this.txt_propertys.y;
            this.descriptionTF.text = _loc2_.ungetDesc;
            return;
         }
         this.updateTitleBtn.enabled = true;
         this.changeTitleBtn.enabled = true;
         this.descriptionTF.visible = true;
         var _loc3_:Array = _loc2_.propertiesAddValues;
         var _loc4_:Array = _loc2_.unEquipPropertiesAddValues;
         var _loc5_:int = int(_loc3_.length);
         var _loc6_:String = "";
         var _loc7_:String = "";
         var _loc8_:int = 0;
         while(_loc8_ < _loc5_)
         {
            _loc9_ = AffixManager.creatAffix(_loc3_[_loc8_].property,_loc3_[_loc8_].value);
            _loc6_ += _loc9_.print() + (_loc8_ % 2 == 0 ? "   " : "\n");
            _loc8_++;
         }
         _loc5_ = int(_loc4_.length);
         _loc8_ = 0;
         while(_loc8_ < _loc5_)
         {
            _loc9_ = AffixManager.creatAffix(_loc4_[_loc8_].property,_loc4_[_loc8_].value);
            _loc7_ += _loc9_.print() + (_loc8_ % 2 == 0 ? "   " : "\n");
            _loc8_++;
         }
         this.line.visible = _loc6_ != "" || _loc7_ != "";
         this.lbl_propertys.text = Globalization.getString("Title.36");
         this.lbl_propertys.visible = _loc6_ != "";
         this.lbl_unEquippropertys.text = Globalization.getString("Title.37");
         this.lbl_unEquippropertys.visible = _loc7_ != "";
         this.txt_propertys.htmlText = _loc6_;
         this.txt_propertys.height = this.txt_propertys.textHeight + 50;
         this.txt_unEquippropertys.htmlText = _loc7_;
         if(_loc7_ != "")
         {
            if(_loc6_ != "")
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
         if(_loc7_ == "")
         {
            this.descriptionTF.y = this.txt_propertys.y + this.txt_propertys.textHeight + 10;
         }
         else
         {
            this.descriptionTF.y = this.txt_unEquippropertys.y + this.txt_unEquippropertys.textHeight + 10;
         }
         this.line.y = this.descriptionTF.y - 2;
         this.descriptionTF.text = _loc2_.titleDes;
         this.descriptionTF.height = this.descriptionTF.textHeight + 10;
         this.sc2.updateUI();
      }
      
      private function onCloseHandler(param1:MouseEvent) : void
      {
         this.close();
      }
      
      public function setTitleList(param1:Array) : void
      {
         var ungetTitle:Dictionary;
         var titleObj:TitleData = null;
         var titleData:TitleData = null;
         var len:int = 0;
         var i:int = 0;
         var titles:Array = null;
         var filterList:Function = null;
         var s:TreeNode3 = null;
         var dt:Date = null;
         var flag:int = 0;
         var listlen:int = 0;
         var titleList:Array = param1;
         filterList = function(param1:*, param2:int, param3:Array):Boolean
         {
            return int(param1.title_id) == int(titles[i].titleID);
         };
         this.tree.clearAll();
         this.descriptionTF.text = "";
         this.txt_propertys.text = "";
         this.line.visible = false;
         this.tree.addGp("1",ResourceManager.getInstance().getString("Globalization","Title.19"));
         this.tree.addGp("2",ResourceManager.getInstance().getString("Globalization","Title.21"));
         this.tree.addGp("3",ResourceManager.getInstance().getString("Globalization","Title.23"));
         this.tree.addGp("4",ResourceManager.getInstance().getString("Globalization","Title.25"));
         this.tree.addGp("5",ResourceManager.getInstance().getString("Globalization","Title.27"));
         this.tree.addGp("6",ResourceManager.getInstance().getString("Globalization","Title.29"));
         if(titleList == null)
         {
            return;
         }
         len = int(titleList.length);
         i = 0;
         while(i < len)
         {
            titleObj = TitleManager.getInstance().getTitleNameByID(int(titleList[i].title_id));
            if(MainData.getInstance().userData.show_title_id == 0)
            {
               this.titleXingName.text = Globalization.getString("petRoom.10");
            }
            else
            {
               titleData = TitleManager.getInstance().getTitleNameByID(MainData.getInstance().userData.show_title_id);
               this.titleXingName.text = titleData.titleName;
            }
            s = TreeNode3(this.tree.addToGp(titleObj.titleType,"" + titleObj.titleID,titleObj.titleName));
            if(titleList[i].is_show == 1)
            {
               this.selectTitleID = titleObj.titleID;
               this.tree.openGp(titleObj.titleType);
               this.titleNameTF.text = titleObj.titleName;
               this.tree.selectNodeByGp(titleObj.titleType,"" + titleObj.titleID);
            }
            if(titleObj.titleTime != "")
            {
               s.islimitTime(true);
               dt = TimeManager.setTimezoneOffset(titleList[i].get_time * 1000);
               flag = Number(dt.date) / 1000 + int(titleObj.titleTime) - TimeManager.getInstance().getTime() / 1000;
               if(flag > 0)
               {
                  if(!this.timer.running)
                  {
                     this.timer.start();
                  }
                  this.dic[titleObj.titleID] = flag;
               }
               else
               {
                  this.tree.delAllById(s.nodeId);
               }
            }
            if(titleObj.titleUrl != "")
            {
               s.iseffecttitle(true);
            }
            if(titleObj.propertiesAddValues.length)
            {
               s.hasProperty = true;
            }
            i += 1;
         }
         titles = TitleManager.getInstance().getTitles();
         len = int(titles.length);
         ungetTitle = new Dictionary();
         i = 0;
         while(i < len)
         {
            if(titles[i].unget_type != -1)
            {
               listlen = int(titleList.filter(filterList).length);
               if(!listlen)
               {
                  if(!listlen && (titles[i].unget_type == 0 || titles[i].priority_level == 0))
                  {
                     titleObj = TitleManager.getInstance().getTitleNameByID(int(titles[i].titleID));
                     this.tree.addToGp(titles[i].titleType,"" + titles[i].titleID,titleObj.titleName,false);
                  }
                  else if(!ungetTitle[titles[i].unget_type] && !listlen)
                  {
                     ungetTitle[titles[i].unget_type] = 1;
                     titleObj = TitleManager.getInstance().getTitleNameByID(int(titles[i].titleID));
                     this.tree.addToGp(titles[i].titleType,"" + titles[i].titleID,titleObj.titleName,false);
                  }
               }
            }
            i++;
         }
      }
      
      public function setTitle() : void
      {
         this.selectTitleID = MainData.getInstance().userData.title;
         this.updateTitleBtn.text = ResourceManager.getInstance().getString("Globalization","Title.13");
         var _loc1_:TitleData = TitleManager.getInstance().getTitleNameByID(this.selectTitleID);
         this.titleNameTF.text = _loc1_.titleName;
         this.tree.selectNodeByGp(_loc1_.titleType,String(this.selectTitleID));
         if(this.searchTitleWin)
         {
            this.searchTitleWin.setData(this.selectTitleID);
         }
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":ResourceManager.getInstance().getString("Globalization","Title.34")});
      }
      
      public function changeTitle() : void
      {
         var _loc1_:TitleData = null;
         if(MainData.getInstance().userData.show_title_id == 0)
         {
            this.titleXingName.text = Globalization.getString("petRoom.10");
            this.changeTitleBtn.text = Globalization.getString("expeditionWorld.123");
            if(this.searchTitleWin)
            {
               this.searchTitleWin.setData(this.selectTitleID);
            }
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("expeditionWorld.125")});
         }
         else
         {
            _loc1_ = TitleManager.getInstance().getTitleNameByID(MainData.getInstance().userData.show_title_id);
            this.titleXingName.text = _loc1_.titleName;
            this.changeTitleBtn.text = Globalization.getString("expeditionWorld.124");
            if(this.searchTitleWin)
            {
               this.searchTitleWin.setData(this.selectTitleID);
            }
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("expeditionWorld.126")});
         }
      }
      
      public function deleteTitle() : void
      {
         this.selectTitleID = 0;
         this.titleNameTF.text = Globalization.getString("petRoom.10");
         this.updateTitleBtn.text = ResourceManager.getInstance().getString("Globalization","Title.15");
         if(this.searchTitleWin)
         {
            this.searchTitleWin.setData(this.selectTitleID);
         }
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":ResourceManager.getInstance().getString("Globalization","Title.35")});
      }
      
      override public function close() : void
      {
         super.close();
         this.timer.stop();
         this.timer.removeEventListener(TimerEvent.TIMER,this.onTimerHandler);
         this.timer = null;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.showUngetTitles = null;
         this.dic = null;
         AppFacade.instance.removeMediator(TitleMediator.NAME);
      }
      
      override public function get posHeight() : Number
      {
         return 540;
      }
   }
}

