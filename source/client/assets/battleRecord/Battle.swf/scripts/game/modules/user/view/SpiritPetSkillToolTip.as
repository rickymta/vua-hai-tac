package game.modules.user.view
{
   import flash.display.Sprite;
   import flash.utils.Dictionary;
   import game.data.spirit.SpiritData;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.xmlParsers.affix.AffixManager;
   import game.xmlParsers.affix.IAffix;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.customTooltip.AbToolTipContainer;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class SpiritPetSkillToolTip extends AbToolTipContainer
   {
      
      public var lineSkin1:UISkin;
      
      public var lineSkin2:UISkin;
      
      public var txt_name:Label;
      
      public var txt_curSpite:Label;
      
      public var label_level:Label;
      
      public var txt_level:Label;
      
      public var label_nengli:Label;
      
      public var txt_nengli:Label;
      
      public var txt_desc:Label;
      
      public var lineSkin3:UISkin;
      
      public var txt_notice:Label;
      
      private var skillDt:SpiritData;
      
      private var slot:SpiritSkillSlot;
      
      private var noticeSp:Sprite;
      
      private var _isNature:Boolean;
      
      public function SpiritPetSkillToolTip(param1:UISkin = null)
      {
         super(UIManager.getUISkin("info_bg"));
         this.addUI();
         this.mouseChildren = false;
         this.mouseEnabled = false;
      }
      
      override public function show(param1:Object = null) : void
      {
         this.skillDt = param1 as SpiritData;
         this.refresh();
      }
      
      public function set isNature(param1:Boolean) : void
      {
         this._isNature = param1;
      }
      
      private function refresh() : void
      {
         this.txt_name.text = this.skillDt.name;
         this.txt_level.text = this.skillDt.level.toString();
         this.txt_desc.text = this.skillDt.description;
         this.setPropLb(this.skillDt);
         this.lineSkin2.y = this.txt_nengli.y + this.txt_nengli.textHeight + 5;
         this.txt_desc.y = this.lineSkin2.y + 5;
         this.slot.demonBtn.visible = false;
         this.noticeSp.parent && removeChild(this.noticeSp);
         resizeBackGroundSize(145,this.txt_desc.y + this.txt_desc.textHeight + 10);
      }
      
      private function addUI() : void
      {
         this.lineSkin1 = UIManager.getUISkin("split_line");
         this.lineSkin1.x = 4;
         this.lineSkin1.y = 40;
         this.lineSkin1.width = 130;
         this.lineSkin1.height = 2;
         this.addChild(this.lineSkin1);
         this.lineSkin2 = UIManager.getUISkin("split_line");
         this.lineSkin2.x = 4;
         this.lineSkin2.y = 106;
         this.lineSkin2.width = 130;
         this.lineSkin2.height = 2;
         this.addChild(this.lineSkin2);
         this.txt_curSpite = new Label(Globalization.getString("expeditionWorld.137"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.txt_curSpite.x = 5;
         this.txt_curSpite.y = 5;
         this.addChild(this.txt_curSpite);
         this.txt_name = new Label("",TextFormatLib.format_0x00FF00_12px_s,[FilterLib.glow_0x272727]);
         this.txt_name.x = 25;
         this.txt_name.y = 20;
         this.addChild(this.txt_name);
         this.slot = new SpiritSkillSlot();
         this.slot.setState();
         this.slot.x = 105;
         this.slot.y = 5;
         addChild(this.slot);
         this.label_level = new Label("[" + Globalization.getString("expeditionWorld.135") + "]:",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.label_level.x = 5;
         this.label_level.y = 46;
         this.addChild(this.label_level);
         this.txt_level = new Label("",TextFormatLib.format_0x00FF00_12px_s,[FilterLib.glow_0x272727]);
         this.txt_level.x = 76;
         this.txt_level.y = 46;
         this.addChild(this.txt_level);
         this.label_nengli = new Label("[" + Globalization.getString("expeditionWorld.136") + "]:",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.label_nengli.x = 5;
         this.label_nengli.y = 66;
         this.addChild(this.label_nengli);
         this.txt_nengli = new Label("",TextFormatLib.format_0x00FF00_12px_s,[FilterLib.glow_0x272727]);
         this.txt_nengli.x = 28;
         this.txt_nengli.y = 86;
         this.addChild(this.txt_nengli);
         this.txt_desc = new Label("",TextFormatLib.format_0x00FF00_12px_s,[FilterLib.glow_0x272727]);
         this.txt_desc.x = 5;
         this.txt_desc.y = 110;
         this.txt_desc.multiline = true;
         this.txt_desc.wordWrap = true;
         this.txt_desc.width = 130;
         this.addChild(this.txt_desc);
         this.noticeSp = new Sprite();
         this.lineSkin3 = UIManager.getUISkin("split_line");
         this.lineSkin3.x = 4;
         this.lineSkin3.width = 128;
         this.lineSkin3.height = 2;
         this.noticeSp.addChild(this.lineSkin3);
         this.txt_notice = new Label(Globalization.getString("expeditionWorld.134"),TextFormatLib.format_0xFF0000_12px,[FilterLib.glow_0x272727]);
         this.txt_notice = new Label(Globalization.getString("pet.67"),TextFormatLib.format_0xFF0000_12px,[FilterLib.glow_0x272727]);
         this.txt_notice.x = 5;
         this.txt_notice.y = 2;
         this.txt_notice.multiline = true;
         this.txt_notice.wordWrap = true;
         this.txt_notice.width = 130;
         this.noticeSp.addChild(this.txt_notice);
      }
      
      public function setPropLb(param1:SpiritData) : void
      {
         var curData:SpiritData = null;
         var genxmlList:XMLList = null;
         var basePropertyStr:String = null;
         var baseProArr:Array = null;
         var growStr:String = null;
         var baseValue:int = 0;
         var affix:IAffix = null;
         var extraStr:String = null;
         var extraArr:Array = null;
         var extraIdArr:Array = null;
         var maxPropNum:int = 0;
         var t:int = 0;
         var data:SpiritData = param1;
         curData = data;
         genxmlList = XmlManager.geniusXml.children().(@id == curData.id);
         basePropertyStr = genxmlList.attribute("base_property");
         baseProArr = basePropertyStr.split("|");
         growStr = genxmlList.attribute("grow_property");
         baseValue = int(baseProArr[1]) + int(growStr) * (curData.level - 1);
         affix = AffixManager.creatAffix(baseProArr[0],int(baseProArr[1]) + int(growStr) * (curData.level - 1));
         extraStr = genxmlList.attribute("extra_pro_need_level");
         extraArr = extraStr.split("|");
         extraIdArr = String(genxmlList.attribute("extra_property_num")).split("|");
         maxPropNum = 0;
         if(curData.level < int(extraArr[0]))
         {
            maxPropNum = 0;
            this.txt_nengli.htmlText = affix.print();
         }
         else if(curData.level >= int(extraArr[extraArr.length - 1]))
         {
            maxPropNum = extraArr.length - 1;
            this.extraPlab(maxPropNum,extraIdArr,baseProArr[0],baseValue);
         }
         else
         {
            t = 0;
            while(t < extraArr.length - 1)
            {
               if(curData.level >= extraArr[t] && curData.level < extraArr[t + 1])
               {
                  maxPropNum = t;
                  break;
               }
               t++;
            }
            this.extraPlab(maxPropNum,extraIdArr,baseProArr[0],baseValue);
         }
      }
      
      private function extraPlab(param1:int, param2:Array, param3:int, param4:int) : void
      {
         var str:String;
         var n:String = null;
         var curId:int = 0;
         var curPropid:int = 0;
         var proAddValue:int = 0;
         var affix:IAffix = null;
         var maxNum:int = param1;
         var idArr:Array = param2;
         var id:int = param3;
         var num:int = param4;
         var curMaxNum:int = maxNum + 1;
         var propIdArr:Array = idArr;
         var curDic:Dictionary = new Dictionary();
         var y:int = 0;
         while(y < curMaxNum)
         {
            curId = int(propIdArr[y]);
            curPropid = int(XmlManager.genius_extra_propertyXml.children().(@id == curId).attribute("affix_id"));
            proAddValue = int(XmlManager.genius_extra_propertyXml.children().(@id == curId).attribute("affix_num"));
            if(curDic[curPropid])
            {
               curDic[curPropid] = int(curDic[curPropid]) + proAddValue;
            }
            else
            {
               curDic[curPropid] = int(proAddValue);
            }
            if(curPropid == id)
            {
               curDic[curPropid] = int(curDic[curPropid]) + proAddValue + num;
            }
            y++;
         }
         str = "";
         for(n in curDic)
         {
            affix = AffixManager.creatAffix(int(n),Number(curDic[n]));
            str += affix.print() + "\n";
         }
         this.txt_nengli.htmlText = str;
      }
   }
}

