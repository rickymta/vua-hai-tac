package game.modules.user.view
{
   import flash.text.TextFormat;
   import game.items.ItemQualityInfo;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.xmlParsers.affix.AffixManager;
   import game.xmlParsers.affix.IAffix;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.createLabel;
   
   public class HeroNatureSkillUpMC extends UISprite
   {
      
      public static const TYPE1:String = "pre";
      
      public static const TYPE2:String = "next";
      
      public var txt_name:Label;
      
      public var txt_property:Label;
      
      private var _type:String;
      
      private var full:UISkin;
      
      public var label_nengli:Label;
      
      public var label_aomi:Label;
      
      public var txt_aomi:Label;
      
      private var _scro:ScrollPane;
      
      private var _sp:UISprite;
      
      public function HeroNatureSkillUpMC(param1:String)
      {
         var _loc3_:TextFormat = null;
         super();
         var _loc2_:UISkin = UIManager.getUISkin("bg_hero_normal");
         _loc2_.setSize(185,268);
         addChild(_loc2_);
         this._type = param1;
         this.txt_name = createLabel("",8,10,132,this,"center",TextFormatLib.format_0xffed89_14px);
         _loc2_ = UIManager.getUISkin("line2");
         _loc2_.width = 144;
         _loc2_.x = 4;
         _loc2_.y = 32;
         addChild(_loc2_);
         this._scro = new ScrollPane(180,220);
         this._scro.x = 2;
         this._scro.y = 36;
         this.addChild(this._scro);
         this._sp = new UISprite();
         this._scro.addToPane(this._sp);
         this.label_nengli = new Label("[" + Globalization.getString("pet.66") + "]:",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.label_nengli.x = 5;
         this.label_nengli.y = 7;
         this._sp.addChild(this.label_nengli);
         _loc3_ = TextFormatLib.format_0x00FF00_12px;
         _loc3_.leading = 3;
         this.txt_property = createLabel("",16,10,140,this._sp,"center",_loc3_,null,true,true);
         _loc3_.leading = 0;
         this.label_aomi = new Label(Globalization.getString("heroNatureSkillTip.1"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.label_aomi.x = 5;
         this._sp.addChild(this.label_aomi);
         _loc3_ = TextFormatLib.format_0x00FF00_12px;
         _loc3_.leading = 3;
         this.txt_aomi = createLabel("",16,10,152,this._sp,"center",_loc3_,null,true,true);
         _loc3_.leading = 0;
      }
      
      public function setData(param1:HeroNatureSkillData, param2:HeroNatureSkillData = null) : void
      {
         var len:int;
         var str:String;
         var str1:String;
         var i:int = 0;
         var affix:IAffix = null;
         var arr:Array = null;
         var curXml:XML = null;
         var upXml:XML = null;
         var skill:HeroNatureSkillData = param1;
         var heroCur:HeroNatureSkillData = param2;
         this.full && this.full.parent && removeChild(this.full) && this.full.dispose();
         this.full = null;
         this.txt_name.htmlText = StringUtil.substitute(Globalization.getString("petSys.106"),"<font color=\'#00ff00\'>" + skill.lv + "</font>");
         len = int(skill.changePropertyID.length);
         str = "";
         i = 0;
         while(i < len)
         {
            affix = AffixManager.creatAffix(skill.changePropertyID[i],skill.increasePerLv[i]);
            str += affix.print() + "\n";
            i++;
         }
         if(skill.description != "")
         {
            str += skill.description + "\n";
         }
         this.txt_property.htmlText = str;
         this.txt_property.y = 23;
         this.label_aomi.y = this.txt_property.textHeight + 26;
         str1 = "";
         if(this._type == TYPE2)
         {
            arr = heroCur.preview.split("|");
            curXml = XmlManager.heroTalentXml.children().(@id == skill.id)[0];
            upXml = XmlManager.heroTalentXml.children().(@id == heroCur.id)[0];
            if(Boolean(curXml.attribute("promotion1Dis")) && curXml.@promotion1Dis != "")
            {
               if(upXml.@promotion1Dis != "")
               {
                  str1 += "<font color=\'" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(7)) + "\'>" + curXml.@promotion1Dis + "</font>" + "\n";
               }
            }
            if(Boolean(curXml.attribute("promotion2Dis")) && curXml.@promotion2Dis != "")
            {
               if(upXml.@promotion2Dis != "")
               {
                  str1 += "<font color=\'" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(7)) + "\'>" + curXml.@promotion2Dis + "</font>" + "\n";
               }
            }
            if(Boolean(curXml.attribute("promotionSkill1Dis")) && curXml.@promotionSkill1Dis != "")
            {
               if(upXml.@promotionSkill1Dis != "")
               {
                  str1 += "<font color=\'" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(7)) + "\'>" + curXml.@promotionSkill1Dis + "</font>" + "\n";
               }
            }
            i = 0;
            while(i < arr.length)
            {
               str1 += "<font color=\'#A6A6A6\'>" + arr[i] + "</font>" + "\n";
               i++;
            }
            if(str1 == "")
            {
               this.label_aomi.visible = false;
            }
            else
            {
               this.label_aomi.visible = true;
            }
         }
         else
         {
            curXml = XmlManager.heroTalentXml.children().(@id == skill.id)[0];
            if(Boolean(curXml.attribute("promotion1Dis")) && curXml.@promotion1Dis != "")
            {
               str1 += "<font color=\'" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(7)) + "\'>" + curXml.@promotion1Dis + "</font>" + "\n";
            }
            if(Boolean(curXml.attribute("promotion2Dis")) && curXml.@promotion2Dis != "")
            {
               str1 += "<font color=\'" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(7)) + "\'>" + curXml.@promotion2Dis + "</font>" + "\n";
            }
            if(Boolean(curXml.attribute("promotionSkill1Dis")) && curXml.@promotionSkill1Dis != "")
            {
               str1 += "<font color=\'" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(7)) + "\'>" + curXml.@promotionSkill1Dis + "</font>" + "\n";
            }
            if(str1 == "")
            {
               this.label_aomi.visible = false;
            }
            else
            {
               this.label_aomi.visible = true;
            }
         }
         this._scro.updateUI();
         this.txt_aomi.htmlText = str1;
         this.txt_aomi.y = this.label_aomi.y + this.label_aomi.height;
      }
      
      private function parseAffixInfo(param1:Array, param2:Boolean = false) : String
      {
         var _loc5_:Array = null;
         if(param1 == null)
         {
            return "";
         }
         var _loc3_:int = int(param1.length);
         var _loc4_:String = "";
         var _loc6_:int = 0;
         while(_loc6_ < _loc3_)
         {
            _loc5_ = param1[_loc6_].split("|");
            _loc4_ += AffixManager.creatAffix(_loc5_[0],param2 ? 0 : Number(_loc5_[1])).print() + "\n";
            _loc6_++;
         }
         return _loc4_;
      }
      
      public function levelFull() : void
      {
         this.txt_name.text = "";
         this.txt_property.text = "";
         this.full = this.full || UIManager.getUISkin("formation_fullStep");
         this.full.x = 24;
         this.full.y = 58;
         addChild(this.full);
         this.label_aomi.visible = false;
         this.label_nengli.visible = false;
         this.txt_aomi.visible = false;
      }
   }
}

