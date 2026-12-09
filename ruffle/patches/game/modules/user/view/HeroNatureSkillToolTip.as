package game.modules.user.view
{
   import flash.display.Sprite;
   import game.items.ItemQualityInfo;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.xmlParsers.affix.AffixManager;
   import game.xmlParsers.affix.IAffix;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.customTooltip.AbToolTipContainer;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class HeroNatureSkillToolTip extends AbToolTipContainer
   {
      
      public var lineSkin1:UISkin;
      
      public var lineSkin2:UISkin;
      
      public var txt_name:Label;
      
      public var label_level:Label;
      
      public var txt_level:Label;
      
      public var label_nengli:Label;
      
      public var txt_nengli:Label;
      
      public var label_aomi:Label;
      
      public var txt_aomi:Label;
      
      public var txt_desc:Label;
      
      public var lineSkin3:UISkin;
      
      public var txt_notice:Label;
      
      private var skillDt:HeroNatureSkillData;
      
      private var slot:HeroNatureSkillSlot;
      
      private var noticeSp:Sprite;
      
      private var _isNature:Boolean;
      
      private var _isShow:Boolean;
      
      public function HeroNatureSkillToolTip(param1:UISkin = null, param2:Boolean = true)
      {
         super(UIManager.getUISkin("info_bg"));
         this._isShow = param2;
         this.addUI();
         this.mouseChildren = false;
         this.mouseEnabled = false;
      }
      
      override public function show(param1:Object = null) : void
      {
         this.skillDt = param1 as HeroNatureSkillData;
         this.refresh();
      }
      
      public function set isNature(param1:Boolean) : void
      {
         this._isNature = param1;
      }
      
      private function refresh() : void
      {
         var str:String;
         var len:int;
         var i:int;
         var str1:String;
         var curXml:XML;
         var offHeight:Number = NaN;
         var affix:IAffix = null;
         this.txt_name.text = this.skillDt.name;
         this.txt_level.text = this.skillDt.lv.toString();
         str = "";
         len = int(this.skillDt.changePropertyID.length);
         i = 0;
         while(i < len)
         {
            if(this._isNature)
            {
               affix = AffixManager.creatAffix(this.skillDt.changePropertyID[i],this.skillDt.increasePerLv[i]);
            }
            else
            {
               affix = AffixManager.creatAffix(this.skillDt.changePropertyID[i],this.skillDt.increasePerLv[i] * this.skillDt.lv);
            }
            if(i == len - 1 && this.skillDt.description == "")
            {
               str += affix.print();
            }
            else
            {
               str += affix.print() + "\n";
            }
            i++;
         }
         if(this.skillDt.description != "")
         {
            str += this.skillDt.description + "\n";
         }
         this.txt_nengli.htmlText = str;
         this.txt_nengli.width = 130;
         this.txt_nengli.wordWrap = true;
         this.label_aomi.y = this.txt_nengli.textHeight + 90;
         str1 = "";
         curXml = XmlManager.heroTalentXml.children().(@id == skillDt.id)[0];
         if(this.skillDt.lv >= 3)
         {
            str1 += "<font color=\'" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(7)) + "\'>" + curXml.@promotion1Dis + "</font>" + "\n";
         }
         else
         {
            str1 += "<font color=\'" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(7)) + "\'>" + StringUtil.substitute(Globalization.getString("heroNatureSkillTip.7"),3) + "</font>" + "\n";
         }
         if(this.skillDt.lv >= 5)
         {
            str1 += "<font color=\'" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(7)) + "\'>" + curXml.@promotion2Dis + "</font>" + "\n";
         }
         else
         {
            str1 += "<font color=\'" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(7)) + "\'>" + StringUtil.substitute(Globalization.getString("heroNatureSkillTip.7"),5) + "</font>" + "\n";
         }
         if(this.skillDt.lv >= 7)
         {
            str1 += "<font color=\'" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(7)) + "\'>" + curXml.@promotionSkill1Dis + "</font>" + "\n";
         }
         else
         {
            str1 += "<font color=\'" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(7)) + "\'>" + StringUtil.substitute(Globalization.getString("heroNatureSkillTip.7"),7) + "</font>" + "\n";
         }
         if(str1 != "")
         {
            this.label_aomi.visible = true;
         }
         else
         {
            this.label_aomi.visible = false;
         }
         this.txt_aomi.htmlText = str1;
         this.txt_aomi.y = this.label_aomi.y + this.label_aomi.height;
         this.txt_aomi.width = 120;
         this.txt_aomi.wordWrap = true;
         this.lineSkin2.y = this.txt_aomi.y + this.txt_aomi.textHeight + 5;
         this.txt_desc.y = this.lineSkin2.y + 5;
         this.txt_desc.text = Globalization.getString("heroNatureSkillTip.10");
         this.slot.icon.setData(UrlManager.getheroNatureSkillImgUrl(this.skillDt.icon));
         this.noticeSp.parent && removeChild(this.noticeSp);
         resizeBackGroundSize(150,this.txt_desc.y + this.txt_desc.textHeight + 10);
         this.label_aomi.visible = this._isShow;
         this.txt_aomi.visible = this._isShow;
         this.txt_desc.visible = this._isShow;
         this.lineSkin2.visible = this._isShow;
         offHeight = this._isShow ? this.height : this.label_aomi.y + 10;
         resizeBackGroundSize(150,offHeight);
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
         this.txt_name = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.txt_name.x = 5;
         this.txt_name.y = 5;
         this.addChild(this.txt_name);
         this.slot = new HeroNatureSkillSlot();
         this.slot.setState();
         this.slot.x = 105;
         this.slot.y = 5;
         addChild(this.slot);
         this.label_level = new Label("[" + Globalization.dengji + "]:",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.label_level.x = 5;
         this.label_level.y = 46;
         this.addChild(this.label_level);
         this.txt_level = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.txt_level.x = 56;
         this.txt_level.y = 46;
         this.addChild(this.txt_level);
         this.label_nengli = new Label("[" + Globalization.getString("pet.66") + "]:",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.label_nengli.x = 5;
         this.label_nengli.y = 66;
         this.addChild(this.label_nengli);
         this.txt_nengli = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.txt_nengli.x = 28;
         this.txt_nengli.y = 86;
         this.addChild(this.txt_nengli);
         this.label_aomi = new Label(Globalization.getString("heroNatureSkillTip.1"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.label_aomi.x = 5;
         this.addChild(this.label_aomi);
         this.txt_aomi = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.txt_aomi.x = 28;
         this.addChild(this.txt_aomi);
         this.txt_desc = new Label("",TextFormatLib.format_0x00FF00_12px_s,[FilterLib.glow_0x272727]);
         this.txt_desc.x = 5;
         this.txt_desc.y = 110;
         this.txt_desc.multiline = true;
         this.txt_desc.wordWrap = true;
         this.txt_desc.width = 140;
         this.addChild(this.txt_desc);
         resizeBackGroundSize(150,this.height);
         this.noticeSp = new Sprite();
         this.lineSkin3 = UIManager.getUISkin("split_line");
         this.lineSkin3.x = 4;
         this.lineSkin3.width = 128;
         this.lineSkin3.height = 2;
         this.noticeSp.addChild(this.lineSkin3);
         this.txt_notice = new Label("Kỹ năng đã khóa, thiết lập lại không bị xóa",TextFormatLib.format_0xFF0000_12px,[FilterLib.glow_0x272727]);
         this.txt_notice = new Label(Globalization.getString("pet.67"),TextFormatLib.format_0xFF0000_12px,[FilterLib.glow_0x272727]);
         this.txt_notice.x = 5;
         this.txt_notice.y = 2;
         this.txt_notice.multiline = true;
         this.txt_notice.wordWrap = true;
         this.txt_notice.width = 130;
         this.noticeSp.addChild(this.txt_notice);
      }
   }
}

