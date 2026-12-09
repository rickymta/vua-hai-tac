package strengthen.mvc.view
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import game.data.MainData;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.items.Item;
   import game.items.framework.items.PartnerDress;
   import game.items.framework.templates.Template_PartnerDress;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.roleHeroTransfor.NumberHelper;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class StrengthenPartnerDressPanel extends UISprite
   {
      
      public static const EVENT_PARTNERDRESS_STR:String = "EVENT_PARTNERDRESS_STR";
      
      private var _itemName:Label;
      
      private var _forgeLv:Label;
      
      private var _itemIcon:Slot;
      
      private var _targetName:Label;
      
      private var _targetLv:Label;
      
      private var _targetIcon:Slot;
      
      private var _strengthBtn:Button;
      
      private var _costMc1:CostComponent;
      
      public var stoneNum:int;
      
      private var _costMc2:CostComponent;
      
      private var _introMaxLabel:Label;
      
      public var maxLvl:int;
      
      private var _costMc3:CostComponent;
      
      private var st:SlotItem;
      
      private var targetSt:SlotItem;
      
      private var arrow:UISkin;
      
      private var intensify:UISkin;
      
      private var growSp:UISprite;
      
      private var littleSp:UISprite;
      
      private var tipsName:Label;
      
      private var tipsIcon:Slot;
      
      public var onceStoneNum:int;
      
      public var onceBellyNum:int;
      
      public function StrengthenPartnerDressPanel()
      {
         super();
         this.initUI();
      }
      
      private static function setArr(param1:String, param2:int, param3:Array) : void
      {
         param3[param2] = param1.split("|");
      }
      
      private function initUI() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(206,416);
         addChild(_loc1_);
         var _loc2_:Label = new Label(Globalization.getString("Strengthen.174"),TextFormatLib.format_0xebce82_12px);
         _loc2_.autoSize = TextFieldAutoSize.CENTER;
         _loc2_.x = 12;
         _loc2_.y = 2;
         _loc2_.width = 180;
         addChild(_loc2_);
         var _loc3_:Label = new Label("",TextFormatLib.format_0xFFED89_12px_center);
         _loc3_.x = 15;
         _loc3_.y = 28;
         _loc3_.wordWrap = true;
         var _loc4_:TextFormat = _loc3_.defaultTextFormat;
         _loc4_.leading = 3;
         _loc3_.defaultTextFormat = _loc4_;
         _loc3_.width = 175;
         addChild(_loc3_);
         _loc3_.text = Globalization.getString("Strengthen.184");
         this.intensify = UIManager.getUISkin("qianghua");
         this.arrow = UIManager.getUISkin("arrow_left");
         this.littleSp = new UISprite();
         this.littleSp.addChild(this.intensify);
         this.intensify.x = 7;
         this.littleSp.addChild(this.arrow);
         this.arrow.y = 20;
         addChild(this.littleSp);
         this.littleSp.x = 77;
         this.littleSp.y = 100;
         this._itemName = new Label("",TextFormatLib.format_0xFFB932_12px);
         this._itemName.autoSize = TextFieldAutoSize.RIGHT;
         this._itemName.x = -35;
         this._itemName.y = 68;
         this._itemName.width = 100;
         addChild(this._itemName);
         this._forgeLv = new Label("",TextFormatLib.format_0x00FF00_12px);
         this._forgeLv.x = 63;
         this._forgeLv.y = 68;
         addChild(this._forgeLv);
         this._itemIcon = new Slot();
         this._itemIcon.x = 20;
         this._itemIcon.y = 98;
         addChild(this._itemIcon);
         this._targetName = new Label("",TextFormatLib.format_0xFFB932_12px);
         this._targetName.autoSize = TextFieldAutoSize.RIGHT;
         this._targetName.x = 80;
         this._targetName.y = 68;
         this._targetName.width = 100;
         addChild(this._targetName);
         this._targetLv = new Label("",TextFormatLib.format_0x00FF00_12px);
         this._targetLv.x = 178;
         this._targetLv.y = 68;
         addChild(this._targetLv);
         this._targetIcon = new Slot();
         this._targetIcon.x = 138;
         this._targetIcon.y = 98;
         addChild(this._targetIcon);
         this._costMc1 = new CostComponent(Globalization.getString("Strengthen.171"),"partnerDressStone");
         this._costMc1.x = 25;
         this._costMc1.y = 240;
         addChild(this._costMc1);
         this._costMc2 = new CostComponent(Globalization.getString("Strengthen.101"));
         this._costMc2.x = 25;
         this._costMc2.y = 270;
         addChild(this._costMc2);
         this._costMc3 = new CostComponent(Globalization.getString("user.1"));
         this._costMc3.x = 25;
         this._costMc3.y = 300;
         addChild(this._costMc3);
         this._strengthBtn = new Button(Globalization.getString("Strengthen.60"),TextFormatLib.format_0xFFB932_12px,70,UIManager.getMultiUISkin("button_big"));
         this._strengthBtn.setTextOffset(0,-1);
         this._strengthBtn.x = 70;
         this._strengthBtn.y = 345;
         addChild(this._strengthBtn);
         this._strengthBtn.addEventListener(MouseEvent.CLICK,this.onClickHandler);
         this._introMaxLabel = new Label("",TextFormatLib.format_verdana_0xffed89_12px);
         this._introMaxLabel.x = 22;
         this._introMaxLabel.y = 210;
         addChild(this._introMaxLabel);
      }
      
      public function upDataCostMc() : void
      {
         var arr:Array;
         var n:int;
         var getStoneNum:Function = null;
         getStoneNum = function(param1:Item):Boolean
         {
            return param1.template is IBasicInterface;
         };
         this.stoneNum = 0;
         arr = MainData.getInstance().bagData.userBag.getItemsByCondition(getStoneNum);
         n = 0;
         while(n < arr.length)
         {
            if(arr[n].itemTemplateID == 121457)
            {
               this.stoneNum += arr[n].data.item_num;
            }
            n++;
         }
         this._costMc1.updateLabelValue(String(this.stoneNum));
      }
      
      public function setData(param1:PartnerDress) : void
      {
         var strengthId:int = 0;
         var dressXml:XMLList = null;
         var limitLvl:String = null;
         var costNum:String = null;
         var userLvl:int = 0;
         var arrLimitLvl:Array = null;
         var arrCostNum:Array = null;
         var costBelly:String = null;
         var costBellyArr:Array = null;
         var levelLimitStr:String = null;
         var levelLimitArr:Array = null;
         var i:int = 0;
         var growUpStr:String = null;
         var growUpArr:Array = null;
         var item:PartnerDress = param1;
         this.clearInfo();
         this._itemName.text = item.name;
         this._forgeLv.text = "+" + item.reinforce_level;
         this.st = new SlotItem();
         this.st.item = item;
         this._itemIcon.setItem(this.st,false,false,false,false);
         this._targetName.text = item.name;
         this._targetLv.text = "+" + (item.reinforce_level + 1);
         this.targetSt = new SlotItem();
         this.targetSt.item = PartnerDress(this.st.item).clone();
         PartnerDress(this.targetSt.item).reinforce_level = item.reinforce_level + 1;
         this._targetIcon.setItem(this.targetSt,false,false,false,false);
         strengthId = int(Template_PartnerDress(item.template).strengthId);
         dressXml = XmlManager.fashionStrength.dress_strength.(@id == strengthId);
         limitLvl = dressXml.@levelLimit;
         costNum = dressXml.@itemNum;
         userLvl = int(MainData.getInstance().groupData.roleModle.level);
         arrLimitLvl = limitLvl.split(",");
         arrLimitLvl.forEach(setArr);
         arrCostNum = costNum.split(",");
         arrCostNum.forEach(setArr);
         costBelly = dressXml.@strengthBelly;
         costBellyArr = costBelly.split(",");
         costBellyArr.forEach(setArr);
         levelLimitStr = dressXml.@levelLimit;
         levelLimitArr = levelLimitStr.split(",");
         levelLimitArr.forEach(setArr);
         i = 0;
         while(i < levelLimitArr.length)
         {
            if(userLvl < levelLimitArr[i][1])
            {
               this.maxLvl = int(levelLimitArr[i][0]) - 1;
               break;
            }
            i++;
         }
         if(userLvl >= levelLimitArr[levelLimitArr.length - 1][1])
         {
            this.maxLvl = levelLimitArr[levelLimitArr.length - 1][0];
         }
         this._introMaxLabel.htmlText = StringUtil.substitute(Globalization.getString("Strengthen.108"),item.name,this.maxLvl);
         this.upDataCostMc();
         if(this.maxLvl == item.reinforce_level)
         {
            this._costMc2.updateLabelValue("0");
            this._costMc3.updateLabelValue("0");
         }
         else
         {
            this.onceStoneNum = int(arrCostNum[item.reinforce_level][1]);
            this.onceBellyNum = int(costBellyArr[item.reinforce_level][1]);
            this._costMc2.updateLabelValue(String(this.onceStoneNum));
            this._costMc3.updateLabelValue(costBellyArr[item.reinforce_level][1]);
         }
         this.tipsName = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.tipsName.text = item.name;
         this.tipsIcon = new Slot();
         this.tipsIcon.setItem(this.st,false,false,false,false);
         growUpStr = Template_PartnerDress(item.template).grownUp;
         growUpArr = growUpStr.split(",");
         growUpArr.forEach(setArr);
         this.growSpData(growUpArr);
         this.littleSp.addEventListener(MouseEvent.MOUSE_OVER,this.tipsHandler);
         this.littleSp.addEventListener(MouseEvent.MOUSE_OUT,this.outTipsHandler);
         if(this.maxLvl == item.reinforce_level)
         {
            this._itemName.x = 72;
            this._forgeLv.x = 120;
            this._itemIcon.x = 77;
            this._targetIcon.visible = false;
            this._targetLv.visible = false;
            this._targetName.visible = false;
            this.littleSp.visible = false;
            this._strengthBtn.visible = false;
         }
         else
         {
            this._itemName.x = 8;
            this._forgeLv.x = 63;
            this._itemIcon.x = 20;
            this._targetIcon.visible = true;
            this._targetLv.visible = true;
            this._targetName.visible = true;
            this.littleSp.visible = true;
            this._strengthBtn.visible = true;
         }
      }
      
      private function tipsHandler(param1:MouseEvent) : void
      {
         if(this.growSp != null)
         {
            this.growSp.visible = true;
         }
      }
      
      private function outTipsHandler(param1:MouseEvent) : void
      {
         this.growSp.visible = false;
      }
      
      private function growSpData(param1:Array) : void
      {
         if(this.growSp != null)
         {
            this.growSp.parent.removeChild(this.growSp);
         }
         this.growSp = new UISprite();
         addChild(this.growSp);
         this.growSp.x = 80;
         this.growSp.mouseChildren = false;
         this.growSp.mouseEnabled = false;
         var _loc2_:UISkin = UIManager.getUISkin("info_bg");
         _loc2_.setSize(190,350);
         this.growSp.addChild(_loc2_);
         this.tipsName.x = 10;
         this.tipsName.y = 10;
         this.tipsName.setTextFormat(TextFormatLib.white_14px);
         this.tipsName.textColor = 16515327;
         this.growSp.addChild(this.tipsName);
         this.tipsIcon.x = 125;
         this.tipsIcon.y = 5;
         this.growSp.addChild(this.tipsIcon);
         var _loc3_:UISkin = UIManager.getUISkin("line2");
         _loc3_.width = 170;
         _loc3_.x = 5;
         _loc3_.y = 55;
         this.growSp.addChild(_loc3_);
         this.addItem(Globalization.getString("Strengthen.109"),5,60,TextFormatLib.format_0xFFF5CE_12px);
         var _loc4_:String = "<font color=\'#00ff00\'>" + "+" + int(param1[1][1]) / 100 + "</font>";
         var _loc5_:String = "<font color=\'#00ff00\'>" + "+" + int(param1[2][1]) / 100 + "</font>";
         var _loc6_:String = "<font color=\'#00ff00\'>" + "+" + int(param1[3][1]) / 100 + "</font>";
         this.addItem(Globalization.getString("infoMc.36") + _loc4_,20,80,TextFormatLib.format_0xFFB932_12px);
         this.addItem(Globalization.getString("infoMc.38") + _loc5_,20,100,TextFormatLib.format_0xFFB932_12px);
         this.addItem(Globalization.getString("infoMc.37") + _loc6_,20,120,TextFormatLib.format_0xFFB932_12px);
         var _loc7_:UISkin = UIManager.getUISkin("line2");
         _loc7_.width = 170;
         _loc7_.x = 5;
         _loc7_.y = 140;
         this.growSp.addChild(_loc7_);
         this.addItem(Globalization.getString("Strengthen.110"),5,150,TextFormatLib.format_0xFFF5CE_12px);
         var _loc8_:String = NumberHelper.getNumberString(int(param1[10][1]) / 10000,4);
         var _loc9_:String = NumberHelper.getNumberString(int(param1[12][1]) / 10000,4);
         var _loc10_:String = NumberHelper.getNumberString(int(param1[14][1]) / 10000,4);
         var _loc11_:String = NumberHelper.getNumberString(int(param1[11][1]) / 10000,4);
         var _loc12_:String = NumberHelper.getNumberString(int(param1[13][1]) / 10000,4);
         var _loc13_:String = NumberHelper.getNumberString(int(param1[15][1]) / 10000,4);
         this.addItem(Globalization.getString("infoMc.44") + "<font color=\'#00ff00\'>+" + _loc8_ + "</font>",20,170,TextFormatLib.format_0xFFB932_12px);
         this.addItem(Globalization.getString("infoMc.45") + "<font color=\'#00ff00\'>+" + _loc9_ + "</font>",20,190,TextFormatLib.format_0xFFB932_12px);
         this.addItem(Globalization.getString("infoMc.46") + "<font color=\'#00ff00\'>+" + _loc10_ + "</font>",20,210,TextFormatLib.format_0xFFB932_12px);
         this.addItem(Globalization.getString("infoMc.47") + "<font color=\'#00ff00\'>+" + _loc11_ + "</font>",100,170,TextFormatLib.format_0xFFB932_12px);
         this.addItem(Globalization.getString("infoMc.48") + "<font color=\'#00ff00\'>+" + _loc12_ + "</font>",100,190,TextFormatLib.format_0xFFB932_12px);
         this.addItem(Globalization.getString("infoMc.49") + "<font color=\'#00ff00\'>+" + _loc13_ + "</font>",100,210,TextFormatLib.format_0xFFB932_12px);
         var _loc14_:UISkin = UIManager.getUISkin("line2");
         _loc14_.width = 170;
         _loc14_.x = 5;
         _loc14_.y = 230;
         this.growSp.addChild(_loc14_);
         this.addItem(Globalization.getString("Strengthen.111"),5,240,TextFormatLib.format_0xFFF5CE_12px);
         var _loc15_:String = param1[4][1];
         var _loc16_:String = param1[5][1];
         var _loc17_:String = param1[6][1];
         var _loc18_:String = param1[7][1];
         var _loc19_:String = param1[8][1];
         var _loc20_:String = param1[9][1];
         var _loc21_:String = param1[0][1];
         this.addItem(Globalization.getString("infoMc.44") + "<font color=\'#00ff00\'>+" + _loc15_ + "</font>",20,260,TextFormatLib.format_0xFFB932_12px);
         this.addItem(Globalization.getString("infoMc.45") + "<font color=\'#00ff00\'>+" + _loc16_ + "</font>",20,280,TextFormatLib.format_0xFFB932_12px);
         this.addItem(Globalization.getString("infoMc.46") + "<font color=\'#00ff00\'>+" + _loc17_ + "</font>",20,300,TextFormatLib.format_0xFFB932_12px);
         this.addItem(Globalization.getString("infoMc.47") + "<font color=\'#00ff00\'>+" + _loc18_ + "</font>",100,260,TextFormatLib.format_0xFFB932_12px);
         this.addItem(Globalization.getString("infoMc.48") + "<font color=\'#00ff00\'>+" + _loc19_ + "</font>",100,280,TextFormatLib.format_0xFFB932_12px);
         this.addItem(Globalization.getString("infoMc.49") + "<font color=\'#00ff00\'>+" + _loc20_ + "</font>",100,300,TextFormatLib.format_0xFFB932_12px);
         this.addItem(Globalization.getString("infoMc.51") + "<font color=\'#00ff00\'>+" + _loc21_ + "</font>",20,320,TextFormatLib.format_0xFFB932_12px);
         this.growSp.visible = false;
      }
      
      private function addItem(param1:String, param2:int, param3:int, param4:TextFormat, param5:uint = 0, param6:Boolean = false, param7:int = 0) : Label
      {
         param4.leading = param7;
         var _loc8_:Label = new Label("",param4,[]);
         param4.leading = 0;
         if(param5)
         {
            _loc8_.textColor = param5;
         }
         _loc8_.multiline = param6;
         _loc8_.wordWrap = param6;
         _loc8_.selectable = false;
         if(param6)
         {
            _loc8_.width = 170;
         }
         _loc8_.htmlText = param1;
         this.growSp.addChild(_loc8_);
         _loc8_.x = param2;
         _loc8_.y = param3;
         return _loc8_;
      }
      
      private function onClickHandler(param1:MouseEvent) : void
      {
         dispatchEvent(new Event(EVENT_PARTNERDRESS_STR));
      }
      
      public function upFashionStoneNum(param1:int) : void
      {
         this._costMc1.updateLabelValue(String(param1));
      }
      
      public function clearInfo() : void
      {
         this._itemIcon.clearInfo();
         this._itemName.text = "";
         this._forgeLv.text = "";
         this._targetIcon.clearInfo();
         this._targetLv.text = "";
         this._targetName.text = "";
         this._introMaxLabel.htmlText = "";
         this.maxLvl = 0;
         this.onceStoneNum = 0;
         this.stoneNum = 0;
         this._costMc1.updateLabelValue("");
         this._costMc2.updateLabelValue("");
         this._costMc3.updateLabelValue("");
         this.littleSp.removeEventListener(MouseEvent.MOUSE_OVER,this.tipsHandler);
         this.littleSp.removeEventListener(MouseEvent.MOUSE_OUT,this.outTipsHandler);
      }
   }
}

import flash.display.Sprite;
import flash.text.TextFormatAlign;
import game.manager.UIManager;
import mmo.ext.font.TextFormatLib;
import mmo.ui.control.UISkin;
import mmo.ui.control.label.Label;

class CostComponent extends Sprite
{
   
   public var elementLable:Label;
   
   private var _labelValue:Label;
   
   public function CostComponent(param1:String, param2:String = "")
   {
      var _loc4_:UISkin = null;
      super();
      var _loc3_:UISkin = UIManager.getUISkin("key_value_bg");
      _loc3_.setSize(160,20);
      addChild(_loc3_);
      this.elementLable = new Label(param1,TextFormatLib.format_0xFFB932_12px);
      addChild(this.elementLable);
      if(param2 != "")
      {
         _loc4_ = UIManager.getUISkin(param2);
         _loc4_.x = 2;
         _loc4_.y = 1;
         addChild(_loc4_);
         this.elementLable.x = 15;
      }
      else
      {
         this.elementLable.width = 60;
         this.elementLable.autoSize = TextFormatAlign.CENTER;
      }
      this._labelValue = new Label("",TextFormatLib.format_0xFFFFFF_12px_center);
      this._labelValue.x = 70;
      this._labelValue.width = 70;
      this._labelValue.autoSize = TextFormatAlign.CENTER;
      addChild(this._labelValue);
   }
   
   public function updateLabelValue(param1:String) : void
   {
      this._labelValue.text = param1;
   }
}
