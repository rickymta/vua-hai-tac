package spirit.mvc.view.heritage
{
   import flash.text.TextFieldAutoSize;
   import game.data.spirit.SpiritData;
   import game.data.spirit.SpiritNatureSkillData;
   import game.items.ItemQualityInfo;
   import game.manager.UIManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.modules.town.view.SpiritAvatar;
   import game.xmlParsers.upgrade.UpgradeManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.progressBar.ProgressBar;
   import spirit.mvc.mc.SkillSlot;
   import util.ChineseString;
   
   public class HeritageImage extends UISprite
   {
      
      public var avatar:SpiritAvatar;
      
      public var text_level:Label;
      
      public var text_name:Label;
      
      public var btn_talent:SkillSlot;
      
      public var bar_exp:ProgressBar;
      
      public var bar_bg:UISkin;
      
      public var txt_exp:Label;
      
      public function HeritageImage()
      {
         var _loc1_:UISkin = null;
         super();
         _loc1_ = UIManager.getUISkin("spiritRole_bg");
         _loc1_.setSize(176,186);
         _loc1_.x = 0;
         _loc1_.y = 0;
         addChild(_loc1_);
         this.avatar = new SpiritAvatar();
         this.avatar.x = 72;
         this.avatar.y = 204;
         addChild(this.avatar);
         this.text_level = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.text_level.x = 40;
         this.text_level.y = 16;
         addChild(this.text_level);
         this.text_name = new Label("",TextFormatLib.format_0xFFF5CE_12px,[FilterLib.glow_0x272727]);
         this.text_name.x = 84;
         this.text_name.y = 15;
         addChild(this.text_name);
         this.btn_talent = new SkillSlot();
         this.btn_talent.x = 130;
         this.btn_talent.y = 40;
         addChild(this.btn_talent);
         this.bar_exp = new ProgressBar(UIManager.getUISkin("pro_blue"),UIManager.getUISkin("pro_gray"));
         this.bar_exp.width = 132;
         this.bar_exp.x = 22;
         this.bar_exp.y = 166;
         addChild(this.bar_exp);
         this.bar_bg = UIManager.getUISkin("pro_bg_battle");
         this.bar_bg.width = 136;
         this.bar_bg.x = 19;
         this.bar_bg.y = 163;
         addChild(this.bar_bg);
         this.txt_exp = new Label("",TextFormatLib.format_0xFFFFFF_9px,[FilterLib.glow_0x272727]);
         this.txt_exp.autoSize = TextFieldAutoSize.CENTER;
         this.txt_exp.x = 22;
         this.txt_exp.y = 161;
         this.txt_exp.width = 132;
         addChild(this.txt_exp);
      }
      
      public function setData(param1:SpiritData) : void
      {
         this.clean();
         if(!param1)
         {
            return;
         }
         this.setIcon(param1);
         this.text_level.text = "Lv." + param1.level;
         this.text_name.htmlText = "<font color=\"" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(param1.quality)) + "\">" + param1.name + "</font>";
         this.setTalent(param1);
         this.setExp(param1);
      }
      
      private function clean() : void
      {
         while(this.avatar.numChildren > 0)
         {
            this.avatar.removeChildAt(0);
         }
         this.text_level.text = "";
         this.text_name.htmlText = "";
         this.btn_talent.setData(null);
         this.btn_talent.visible = false;
         this.bar_exp.updateProgressByVal(0,1);
         this.bar_exp.visible = false;
         this.bar_bg.visible = false;
         this.txt_exp.text = "";
      }
      
      private function setIcon(param1:SpiritData) : void
      {
         while(this.avatar.numChildren > 0)
         {
            this.avatar.removeChildAt(0);
         }
         if(param1.petUIoffset.length == 2)
         {
            if(int(param1.petUIoffset[0]) > 10000)
            {
               this.avatar.x -= int(param1.petUIoffset[0]) - 10000;
            }
            else
            {
               this.avatar.x += int(param1.petUIoffset[0]);
            }
            if(int(param1.petUIoffset[1]) > 10000)
            {
               this.avatar.y -= int(param1.petUIoffset[1]) - 10000;
            }
            else
            {
               this.avatar.y += int(param1.petUIoffset[1]);
            }
         }
         this.avatar.init(int(param1.action_tempID));
      }
      
      private function setTalent(param1:SpiritData) : void
      {
         var _loc2_:SpiritNatureSkillData = new SpiritNatureSkillData({
            "id":param1.natural_skills_id,
            "lv":1
         });
         this.btn_talent.setData(_loc2_);
         this.btn_talent.visible = true;
      }
      
      private function setExp(param1:SpiritData) : void
      {
         var _loc2_:int = int(param1.expUpgradeID);
         var _loc3_:int = int(UpgradeManager.instance.getNeedExpBylevel(_loc2_,param1.level + 1));
         try
         {
            this.bar_exp.updateProgressByVal(param1.exp,_loc3_);
         }
         catch(e:Error)
         {
         }
         this.txt_exp.text = "EXP " + this.localValue(param1.exp) + "/" + this.localValue(_loc3_);
         this.bar_exp.visible = true;
         this.bar_bg.visible = true;
      }
      
      private function localValue(param1:int) : String
      {
         return ChineseString.numFloorToString(param1,100000);
      }
   }
}

