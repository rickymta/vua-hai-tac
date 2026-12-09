package spirit.view
{
   import game.data.spirit.SpiritNatureSkillData;
   import game.items.ItemQualityInfo;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.town.view.PetAvatar;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class SpiritLittleCompUI extends UISprite
   {
      
      private var nameLb:Label;
      
      public var spiritIcon:PetAvatar;
      
      public var curSpiritId:int;
      
      public var curBg:UISkin;
      
      public var onBg:UISkin;
      
      public var clickBg:UISkin;
      
      public var skillSlot:SpiritSkillSlot;
      
      public function SpiritLittleCompUI()
      {
         super();
         this.initUI();
      }
      
      private function initUI() : void
      {
         this.curBg = UIManager.getUISkin("spiritLittleCompBg2");
         addChild(this.curBg);
         this.onBg = UIManager.getUISkin("spiritLittleCompBg");
         this.onBg.visible = false;
         addChild(this.onBg);
         this.clickBg = UIManager.getUISkin("spiritLittleCompBg1");
         this.clickBg.visible = false;
         addChild(this.clickBg);
         this.nameLb = new Label("",TextFormatLib.format_0xffed89_12px);
         this.nameLb.x = 75 + 30;
         this.nameLb.y = 40;
         addChild(this.nameLb);
         this.spiritIcon = new PetAvatar();
         this.spiritIcon.x = 90 + 15;
         this.spiritIcon.y = 240;
         addChild(this.spiritIcon);
         this.skillSlot = new SpiritSkillSlot();
         this.skillSlot.x = this.spiritIcon.x + 50;
         this.skillSlot.y = 60;
         addChild(this.skillSlot);
      }
      
      public function setSpiritData(param1:int) : void
      {
         var curId:String = null;
         var curXmllist:XMLList = null;
         var curName:String = null;
         var curQuality:int = 0;
         var curActionId:int = 0;
         var curNatural_skills_id:int = 0;
         var curNatureSkill:SpiritNatureSkillData = null;
         var spiritId:int = param1;
         if(spiritId != 0)
         {
            curId = String(spiritId);
            this.curSpiritId = int(curId);
            curXmllist = XmlManager.geniusXml.children().(@id == curId);
            curName = curXmllist.attribute("name");
            curQuality = int(curXmllist.attribute("quality"));
            curActionId = int(curXmllist.attribute("show_action_id"));
            curNatural_skills_id = int(curXmllist.attribute("natural_skills_id"));
            this.nameLb.text = curName;
            this.nameLb.textColor = ItemQualityInfo.getQualityColor(curQuality);
            this.spiritIcon.init(curActionId);
            this.spiritIcon.visible = true;
            curNatureSkill = new SpiritNatureSkillData({
               "id":curNatural_skills_id,
               "lv":1
            });
            this.skillSlot.setData(curNatureSkill);
            this.skillSlot.visible = true;
         }
         else
         {
            this.spiritIcon.visible = false;
            this.skillSlot.visible = false;
         }
      }
   }
}

