package game.modules.user.view.HeroInfoBoard.heroInfoPanel.learnSkill
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailData;
   import game.data.skill.SkillAndBuffXMLManager;
   import game.data.skill.SkillInfoADT;
   import game.modules.guide.manager.GuideManager;
   import game.modules.guide.step.Step;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.event.TabEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import util.Globalization;
   
   public class LearnAndEquipSkillInnerMediator extends Mediator
   {
      
      public static const NAME:String = "LearnAndEquipSkillInnerMediator";
      
      public function LearnAndEquipSkillInnerMediator()
      {
         super(NAME);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.HERO_LEARN_SKILL_REFRESH];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.HERO_LEARN_SKILL_REFRESH:
               if(this.viewComponent != null)
               {
                  this.refresh(Boolean(param1.getBody()));
               }
         }
      }
      
      private function onTabChange(param1:Event) : void
      {
         this.refresh(false);
      }
      
      private function sortSkill(param1:Vector.<SkillInfoADT>) : void
      {
         var _loc4_:SkillInfoADT = null;
         var _loc2_:HeroDetailData = MainData.getInstance().groupData.roleModle;
         var _loc3_:int = 0;
         while(_loc3_ < param1.length)
         {
            _loc4_ = _loc2_.indexLearnedSkill(param1[_loc3_].id);
            if(_loc4_)
            {
               param1[_loc3_].indexPrice = _loc4_.indexPrice;
            }
            _loc3_++;
         }
         param1.sort(this.sort);
      }
      
      private function sort(param1:SkillInfoADT, param2:SkillInfoADT) : int
      {
         if(param1.indexPrice > param2.indexPrice)
         {
            return -1;
         }
         if(param1.indexPrice == param2.indexPrice)
         {
            return 0;
         }
         return 1;
      }
      
      public function refresh(param1:Boolean = false) : void
      {
         var _loc3_:int = 0;
         var _loc4_:Vector.<SkillInfoADT> = null;
         var _loc2_:HeroDetailData = MainData.getInstance().groupData.roleModle;
         if(this.uiView.tab.selectedIndex == 1)
         {
            _loc3_ = int(_loc2_.skillInfo.nomalSkill.id);
            _loc4_ = _loc2_.learnedNormalSkills.slice();
         }
         else
         {
            _loc3_ = int(_loc2_.skillInfo.killSkill.id);
            _loc4_ = HeroDataUtil.indexTranforAllSkills(_loc2_.transfer_num,_loc2_.htid);
            _loc4_ = _loc4_.concat(_loc2_.learnedFromOtherPeople);
         }
         this.sortSkill(_loc4_);
         this.uiView.skillItem.tid = _loc3_;
         this.uiView.skillItem.selectedAble = false;
         this.uiView.skillNameValue.text = SkillAndBuffXMLManager.indexSkillName(this.uiView.skillItem.tid).substr(0,4);
         if(_loc4_)
         {
            if(!param1)
            {
               this.uiView.page.addAllItem(_loc4_,this.uiView.tab.selectedIndex);
            }
            else
            {
               this.uiView.page.refreshAllItemWithoutChangePage(_loc4_,this.uiView.tab.selectedIndex);
            }
            this.uiView.page.refreshUI();
            this.uiView.page.callBack = this.onSelectChange;
         }
         else
         {
            this.uiView.page.removeAllContainerChildren();
         }
         this.uiView.learnSkillBtn.addEventListener(MouseEvent.CLICK,this.onLearnSkillClick);
         this.uiView.equipSkillBtn.addEventListener(MouseEvent.CLICK,this.onEquipSkillClick);
         this.uiView.learnSkillBtn.enabled = false;
         this.uiView.equipSkillBtn.enabled = false;
         this.uiView.tab.addEventListener(TabEvent.Tab_IndexChange,this.onTabChange);
      }
      
      private function onSelectChange(param1:SkillButton) : void
      {
         var _loc2_:int = 0;
         var _loc3_:HeroDetailData = null;
         if(param1.selected)
         {
            if(this.uiView.lastSelect == null)
            {
               this.uiView.lastSelect = param1;
            }
            else if(this.uiView.lastSelect != param1)
            {
               this.uiView.lastSelect.reset();
               this.uiView.lastSelect = param1;
            }
            this.uiView.learnSkillMoneyValue.text = HeroDataUtil.indexLearnSkillMoney(this.uiView.lastSelect.tid).toString();
            this.uiView.equipSkillMoneyValue.text = HeroDataUtil.indexEquipSkillMoney(this.uiView.lastSelect.tid).toString();
            _loc2_ = int(this.uiView.lastSelect.tid);
            _loc3_ = MainData.getInstance().groupData.roleModle;
            if(this.uiView.tab.selectedIndex == 1)
            {
               this.uiView.learnSkillBtn.enabled = false;
               this.uiView.equipSkillBtn.enabled = _loc2_ != _loc3_.skillInfo.nomalSkill.id;
               return;
            }
            if(_loc3_.hasLearnSkill(_loc2_))
            {
               this.uiView.learnSkillBtn.enabled = false;
               if(_loc2_ != _loc3_.skillInfo.killSkill.id)
               {
                  this.uiView.equipSkillBtn.enabled = true;
               }
               else
               {
                  this.uiView.equipSkillBtn.enabled = false;
               }
            }
            else
            {
               GuideManager.getInstance().nextStep(Step.SKILL,1);
               this.uiView.learnSkillBtn.enabled = true;
               this.uiView.equipSkillBtn.enabled = false;
            }
         }
         else
         {
            this.uiView.lastSelect = null;
            this.uiView.learnSkillBtn.enabled = false;
            this.uiView.equipSkillBtn.enabled = false;
         }
      }
      
      private function onLearnSkillClick(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         if(int(this.uiView.learnSkillMoneyValue.text) > MainData.getInstance().userData.belly_num)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":"Không đủ Beri, không thể học kỹ năng này",
               "textFormat":TextFormatLib.greenbig_14px
            });
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.HERO_LEARN_NEW_SKILL,{
               "skill":this.uiView.lastSelect.tid,
               "moneyCost":int(this.uiView.learnSkillMoneyValue.text)
            });
         }
      }
      
      private function onEquipSkillClick(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         if(int(this.uiView.equipSkillMoneyValue.text) > MainData.getInstance().userData.belly_num)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("hero.21"),
               "textFormat":TextFormatLib.greenbig_14px
            });
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.HERO_LEARN_EQUIP_SKILL,{
               "skill":this.uiView.lastSelect.tid,
               "moneyCost":int(this.uiView.equipSkillMoneyValue.text),
               "type":this.uiView.tab.selectedIndex
            });
         }
      }
      
      private function get uiView() : RoleHeroLearnSkillWindow
      {
         return this.viewComponent as RoleHeroLearnSkillWindow;
      }
   }
}

