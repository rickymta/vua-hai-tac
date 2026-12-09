package game.modules.rideDecoration.view.ui
{
   import flash.geom.Point;
   import flash.text.TextFormat;
   import game.data.MainData;
   import game.data.rideDecoration.RideDecorationData;
   import game.data.tech.AffixType;
   import game.items.ItemQualityInfo;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.modules.rideDecoration.manager.DecorationInfo;
   import game.modules.rideDecoration.manager.DecorationManager;
   import game.modules.rideDecoration.manager.EquipPositionInfo;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.roleHeroTransfor.NumberHelper;
   import game.xmlParsers.affix.AffixManager;
   import game.xmlParsers.affix.IAffix;
   import mmo.Core;
   import mmo.ext.color.ColorLib;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class DecorationIconTips extends UISprite
   {
      
      private var _bg:UISkin;
      
      private var _iconBg:UISkin;
      
      private var _icon:Icon;
      
      public function DecorationIconTips()
      {
         super();
         this.initUI();
      }
      
      private function initUI() : void
      {
         this._bg = UIManager.getUISkin("info_bg");
         this._bg.width = 180;
         this.addChild(this._bg);
         this._icon = new Icon();
         this._icon.x = 125;
         this._icon.y = 4;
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
            _loc8_.width = 175;
         }
         _loc8_.htmlText = param1;
         this.addChild(_loc8_);
         _loc8_.x = param2;
         _loc8_.y = param3;
         _loc8_.height = _loc8_.textHeight;
         return _loc8_;
      }
      
      public function setData(param1:int, param2:int, param3:Point, param4:Boolean = false, param5:String = "left") : void
      {
         var posInfo:EquipPositionInfo;
         var posLevel:int;
         var ratioNum:Number;
         var propertyArr:Array;
         var decorationData:RideDecorationData;
         var oldNatureIds:Array;
         var addValue:String = null;
         var i:int = 0;
         var line1:UISkin = null;
         var str:String = null;
         var info:Array = null;
         var numberlimit:int = 0;
         var numColor:uint = 0;
         var strColor:String = null;
         var star:UISkin = null;
         var xml:XML = null;
         var attr:int = 0;
         var strValue:String = null;
         var strArr:Array = null;
         var affix:IAffix = null;
         var num:int = 0;
         var color:uint = 0;
         var starTxt:Label = null;
         var id:int = param1;
         var pos:int = param2;
         var point:Point = param3;
         var isShowAdd:Boolean = param4;
         var dir:String = param5;
         var h:int = 30;
         var decorationInfo:DecorationInfo = DecorationManager.getDecorationInfoById(id);
         this._iconBg = Slot.getQualityBorder(decorationInfo.decorationQuality);
         this._iconBg.x = 125;
         this._iconBg.y = 4;
         this.addChild(this._iconBg);
         posInfo = DecorationManager.getPositionInfoById(pos);
         posLevel = int(MainData.getInstance().rideDecorationData.getPositionInfoById(pos).level);
         ratioNum = dir == "left" ? posInfo.getRatioById(posLevel) : posInfo.getRatioById(posLevel + 1);
         this._icon.setData(UrlManager.getRideDecorationUrl(decorationInfo.decorationIcon));
         this.addChild(this._icon);
         this.addItem(decorationInfo.decorationName,5,5,TextFormatLib.format_0xFFB932_14px,ItemQualityInfo.getQualityColor(decorationInfo.decorationQuality)).width + 6;
         this.addItem(Globalization.getString("infoMc.22"),5,h,TextFormatLib.format_0xFFF5CE_12px);
         h += this.addItem(decorationInfo.type,50,h,TextFormatLib.format_0xFFF5CE_12px).textHeight + 5;
         this.addItem(Globalization.getString("infoMc.2"),5,h,TextFormatLib.format_0xFFF5CE_12px);
         h += this.addItem(StringUtil.substitute(Globalization.getString("infoMc.3"),decorationInfo.decorationQuality),50,h,TextFormatLib.white_12px,ItemQualityInfo.getQualityColor(decorationInfo.decorationQuality)).textHeight + 5;
         h += this.addItem(Globalization.getString("infoMc.41"),5,h,TextFormatLib.format_0xFFB932_12px).textHeight + 5;
         propertyArr = decorationInfo.baseProperty;
         i = 0;
         while(i < propertyArr.length)
         {
            str = "";
            info = propertyArr[i].split("|");
            addValue = NumberHelper.getNumberString(int(info[1]) * ratioNum,2);
            if(int(info[0]) == AffixType.type1)
            {
               str += isShowAdd ? StringUtil.substitute(Globalization.getString("infoMc.54"),info[1]," + " + addValue) + "\n" : StringUtil.substitute(Globalization.getString("decotation.18"),info[1]) + "\n";
            }
            if(int(info[0]) == AffixType.type6)
            {
               str += isShowAdd ? StringUtil.substitute(Globalization.getString("infoMc.55"),info[1]," + " + addValue) + "\n" : StringUtil.substitute(Globalization.getString("decotation.19"),info[1]) + "\n";
            }
            if(int(info[0]) == AffixType.type9)
            {
               str += isShowAdd ? StringUtil.substitute(Globalization.getString("infoMc.56"),info[1]," + " + addValue) + "\n" : StringUtil.substitute(Globalization.getString("decotation.20"),info[1]) + "\n";
            }
            if(int(info[0]) == AffixType.type7)
            {
               str += isShowAdd ? StringUtil.substitute(Globalization.getString("infoMc.57"),info[1]," + " + addValue) + "\n" : StringUtil.substitute(Globalization.getString("decotation.21"),info[1]) + "\n";
            }
            if(int(info[0]) == AffixType.type10)
            {
               str += isShowAdd ? StringUtil.substitute(Globalization.getString("infoMc.58"),info[1]," + " + addValue) + "\n" : StringUtil.substitute(Globalization.getString("decotation.22"),info[1]) + "\n";
            }
            if(int(info[0]) == AffixType.type8)
            {
               str += isShowAdd ? StringUtil.substitute(Globalization.getString("infoMc.59"),info[1]," + " + addValue) + "\n" : StringUtil.substitute(Globalization.getString("decotation.23"),info[1]) + "\n";
            }
            if(int(info[0]) == AffixType.type11)
            {
               str += isShowAdd ? StringUtil.substitute(Globalization.getString("infoMc.60"),info[1]," + " + addValue) + "\n" : StringUtil.substitute(Globalization.getString("decotation.24"),info[1]) + "\n";
            }
            h += this.addItem(str,25,h,TextFormatLib.format_0xFFB932_12px).textHeight + 5;
            i++;
         }
         line1 = UIManager.getUISkin("line2");
         line1.width = 170;
         line1.x = 5;
         line1.y = h;
         h += 6;
         addChild(line1);
         decorationData = MainData.getInstance().rideDecorationData;
         oldNatureIds = decorationData.getDecorationOldIDsNature(decorationInfo.suitId,id);
         if(Boolean(oldNatureIds) && oldNatureIds.length != 0)
         {
            numberlimit = DecorationItem.check(decorationInfo.numberlimit);
            numColor = ItemQualityInfo.getQualityColor(numberlimit);
            strColor = "#" + numColor.toString(16);
            star = UIManager.getUISkin("miniStar");
            star.x = this.width - 26;
            star.y = h + 2;
            this.addChild(star);
            h += this.addItem(StringUtil.substitute(Globalization.getString("refine.14"),oldNatureIds.length,decorationInfo.deftNum,strColor,decorationInfo.numberlimit),5,h,TextFormatLib.format_0xFFF5CE_12px,ColorLib.purple).textHeight + 5;
            i = 0;
            while(i < oldNatureIds.length)
            {
               if(oldNatureIds[i] != 0)
               {
                  xml = XmlManager.getXml("HorseDecorationStar").elements().(@id == oldNatureIds[i].id)[0];
                  attr = int(xml.@affixid);
                  strValue = "value" + oldNatureIds[i].star;
                  strArr = String(xml.attribute(strValue)).split("|");
                  affix = AffixManager.creatAffix(attr,strArr[0]);
                  num = DecorationItem.check(oldNatureIds[i].star);
                  color = ItemQualityInfo.getQualityColor(num);
                  str = affix.print();
                  h += this.addItem(str,25,h,TextFormatLib.format_0xDE23AA_12px,color).textHeight + 5;
                  starTxt = new Label("",TextFormatLib.format_0xDE23AA_12px,[FilterLib.glow_0x272727]);
                  starTxt.x = this.width - 43;
                  starTxt.y = h - 19;
                  this.addChild(starTxt);
                  starTxt.textColor = color;
                  if(int(oldNatureIds[i].star) == decorationInfo.numberlimit)
                  {
                     starTxt.text = Globalization.getString("infoMc.69");
                  }
                  else
                  {
                     starTxt.text = String(oldNatureIds[i].star);
                  }
                  star = UIManager.getUISkin("miniStar");
                  star.x = this.width - 26;
                  star.y = h - 16;
                  this.addChild(star);
               }
               i++;
            }
            line1 = UIManager.getUISkin("line2");
            line1.width = 170;
            line1.x = 5;
            line1.y = h;
            h += 6;
            addChild(line1);
         }
         h += this.addItem(decorationInfo.description,5,h,TextFormatLib.format_0xFFF5CE_12px,0,true).textHeight + 5;
         this._bg.height = h + 5;
         this.x = point.x;
         this.y = point.y;
         if(point.y + this.height > Core.stgH)
         {
            this.y = point.y - this.height + 53;
         }
         if(point.x + this.width > Core.stgW)
         {
            this.x = point.x - this.width - 48;
         }
         this.x < 0 && (this.x = 0);
         this.y < 0 && (this.y = 0);
         Core.mainView.addChild(this);
      }
   }
}

