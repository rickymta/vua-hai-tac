package game.modules.user.view.HeroInfoBoard.heroInfoPanel.learnSkill
{
   import flash.events.Event;
   import game.data.skill.SkillInfoADT;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.employeesList.ImageSelectAbleButton;
   import mmo.ui.control.customTooltip.CustomToolTipManager;
   import mmo.ui.control.customTooltip.IToolTipAble;
   
   public class SkillButton extends ImageSelectAbleButton implements IToolTipAble
   {
      
      private var skillADT:SkillInfoADT = new SkillInfoADT();
      
      private var showTootip:Boolean;
      
      public function SkillButton(param1:uint = 0, param2:Boolean = true)
      {
         this.showTootip = param2;
         this.imageURLgetter = this.getSkillIMageURL;
         this.skillADT.id = param1;
         super(param1);
         if(param1 > 0)
         {
            this.tid = param1;
         }
         addEventListener(Event.ADDED_TO_STAGE,this.addToStageHandler);
      }
      
      protected function addToStageHandler(param1:Event) : void
      {
         if(_tid > 0 && this.showTootip)
         {
            CustomToolTipManager.instance.add(this);
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         removeEventListener(Event.ADDED_TO_STAGE,this.addToStageHandler);
      }
      
      private function getSkillIMageURL(param1:uint) : String
      {
         return this.skillADT.iconURL;
      }
      
      override public function set tid(param1:uint) : void
      {
         if(param1 > 0)
         {
            this.skillADT.id = param1;
            if(this.showTootip)
            {
               if(!CustomToolTipManager.instance.hasElement(this))
               {
                  CustomToolTipManager.instance.add(this);
               }
            }
         }
         super.tid = param1;
      }
      
      public function get toolTipData() : Object
      {
         return this.skillADT;
      }
      
      public function get toolTipContentClass() : Class
      {
         return skillTooltip;
      }
   }
}

