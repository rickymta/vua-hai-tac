package pushtowerfight.view.formation
{
   import flash.display.MovieClip;
   import flash.utils.getDefinitionByName;
   import game.data.group.HeroDataUtil;
   import game.data.skill.SkillInfoADT;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.seeObjectInfo.command.OtherHeroGiftInfoADT;
   import game.modules.user.view.HeroNatureSkillData;
   import game.mvc.AppFacade;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.slot.SlotTemplete;
   import mmo.ui.control.window.PopUpWindow;
   import pushtowerfight.mediator.PushPowerBossInfoPaneMediator;
   import util.Globalization;
   
   public class PushPowerBossInfoPane extends PopUpWindow
   {
      
      public static const NAME:String = "bossInfoPane";
      
      private var infoMC:PushTowerBossInfoMC;
      
      private var skills:Array;
      
      private var currentPage:int;
      
      private var propertyEffect:MovieClip;
      
      public function PushPowerBossInfoPane()
      {
         super(516,378);
         title = Globalization.getString("copy.77");
         isLive = true;
         pane.y -= 8;
         pane.x = 10;
         this.infoMC = new PushTowerBossInfoMC();
         pane.addChild(this.infoMC);
         this.infoMC.pageNavigator.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePage_Handler);
         AppFacade.instance.registerMediator(new PushPowerBossInfoPaneMediator(PushPowerBossInfoPaneMediator.NAME,this));
      }
      
      private function changePage_Handler(param1:PageNavigatorEvent) : void
      {
         var _loc3_:int = 0;
         var _loc4_:SkillInfoADT = null;
         this.currentPage = param1.currentPage;
         var _loc2_:uint = 0;
         while(_loc2_ < 2)
         {
            _loc3_ = (this.currentPage - 1) * 2 + _loc2_;
            if(Boolean(this.skills) && Boolean(this.skills[_loc3_]))
            {
               _loc4_ = this.skills[_loc3_];
               if(_loc4_.id != 0)
               {
                  this.infoMC["skill" + (_loc2_ + 1)].visible = true;
                  this.infoMC["skill" + (_loc2_ + 1)].txt_name.text = _loc4_.name;
                  this.infoMC["skill" + (_loc2_ + 1)].txt_desc.text = _loc4_.des;
                  this.infoMC["skill" + (_loc2_ + 1)].icon.setData(_loc4_.rangeIMGURL);
               }
            }
            else
            {
               this.infoMC["skill" + (_loc2_ + 1)].visible = false;
            }
            _loc2_++;
         }
      }
      
      public function setData(param1:int, param2:String, param3:int, param4:String, param5:Array, param6:Array, param7:OtherHeroGiftInfoADT) : void
      {
         var skillData:HeroNatureSkillData;
         var fruitLen:int;
         var i:int;
         var talentID:int = 0;
         var s:SlotTemplete = null;
         var bossID:int = param1;
         var bossName:String = param2;
         var bossLv:int = param3;
         var desc:String = param4;
         var skills:Array = param5;
         var fruits:Array = param6;
         var tianfu:OtherHeroGiftInfoADT = param7;
         this.infoMC.txt_name.text = "Lv." + bossLv + " " + bossName;
         this.infoMC.txt_name.textColor = HeroDataUtil.indexHeroNameColor(bossID);
         this.infoMC.txt_bossFeature.text = desc;
         this.infoMC.img.refresh(bossID);
         this.infoMC.img.standMC && this.infoMC.img.standMC.play();
         this.infoMC.slot1.clearInfo();
         this.infoMC.slot2.clearInfo();
         this.infoMC.slot3.clearInfo();
         skillData = new HeroNatureSkillData();
         if(XmlManager.tuitu_hero.children().(@htid == bossID)[0])
         {
            talentID = int(XmlManager.tuitu_hero.children().(@htid == bossID)[0].@talentId);
            if(talentID)
            {
               skillData.setInfo(bossID,talentID);
               this.infoMC.talentSlot.setData(skillData,false);
               this.infoMC.talentSlot.visible = true;
            }
            else
            {
               this.infoMC.talentSlot.visible = false;
            }
         }
         else
         {
            this.infoMC.talentSlot.visible = false;
         }
         fruitLen = fruits.length + 1;
         i = 1;
         while(i < fruitLen)
         {
            if(fruits[i - 1])
            {
               s = new SlotTemplete();
               s.tempID = fruits[i - 1];
               this.infoMC["slot" + i].setItem(s,false,false,false,false);
            }
            i++;
         }
         this.skills = skills;
         if(skills.length > 2)
         {
            this.infoMC.pageNavigator.visible = true;
         }
         else
         {
            this.infoMC.pageNavigator.visible = false;
         }
         this.removeUI();
         this.addSSSMc(tianfu.stringOfAtt,this.infoMC.phyattack_mc);
         this.infoMC.phyattack_mc.setToolTip(tianfu.valueOfAtt.toString());
         this.addSSSMc(tianfu.stringOfAttDef,this.infoMC.phydefend_mc);
         this.infoMC.phydefend_mc.setToolTip(tianfu.valueOfAttDef.toString());
         this.addSSSMc(tianfu.stringOfKill,this.infoMC.killattack_mc);
         this.infoMC.killattack_mc.setToolTip(tianfu.valueOfKill.toString());
         this.addSSSMc(tianfu.stringOfKillDef,this.infoMC.killdefend_mc);
         this.infoMC.killdefend_mc.setToolTip(tianfu.valueOfKillDef.toString());
         this.addSSSMc(tianfu.stringOfMgi,this.infoMC.magicattack_mc);
         this.infoMC.magicattack_mc.setToolTip(tianfu.valueOfMgi.toString());
         this.addSSSMc(tianfu.stringOfMgiDef,this.infoMC.magicdefend_mc);
         this.infoMC.magicdefend_mc.setToolTip(tianfu.valueOfMgiDef.toString());
         this.infoMC.pageNavigator.dispatchEvent(new PageNavigatorEvent(PageNavigatorEvent.PAGE_CHANGE,1));
         this.infoMC.pageNavigator.init(1,Math.ceil(skills.length / 2));
      }
      
      private function addSSSMc(param1:String, param2:UISprite) : void
      {
         var _loc3_:Class = getDefinitionByName(param1) as Class;
         if(param1.indexOf("SSSS") != -1)
         {
            this.propertyEffect = new _loc3_() as MovieClip;
            this.propertyEffect.y = 6;
            this.propertyEffect.x = 8;
            param2.addChild(this.propertyEffect);
         }
         else
         {
            param2.addChild(UIManager.getUISkin(param1));
         }
      }
      
      override public function close() : void
      {
         this.infoMC.img.standMC && this.infoMC.img.standMC.stop();
         super.close();
      }
      
      public function removeUI() : void
      {
         this.infoMC.phyattack_mc.numChildren && this.infoMC.phyattack_mc.removeChildAt(0);
         this.infoMC.phydefend_mc.numChildren && this.infoMC.phydefend_mc.removeChildAt(0);
         this.infoMC.killattack_mc.numChildren && this.infoMC.killattack_mc.removeChildAt(0);
         this.infoMC.killdefend_mc.numChildren && this.infoMC.killdefend_mc.removeChildAt(0);
         this.infoMC.magicattack_mc.numChildren && this.infoMC.magicattack_mc.removeChildAt(0);
         this.infoMC.magicdefend_mc.numChildren && this.infoMC.magicdefend_mc.removeChildAt(0);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(PushPowerBossInfoPaneMediator.NAME);
      }
   }
}

