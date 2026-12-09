package view.components
{
   import game.data.formation.FormationData;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import view.mc.FormationInfoMCOfTowerFight;
   
   public class CopyFormationInfoOfTowerFight extends UISprite
   {
      
      private var bgSkin:UISkin;
      
      private var descTxt:Label;
      
      private var notice:Label;
      
      private var formationMC:FormationInfoMCOfTowerFight;
      
      public function CopyFormationInfoOfTowerFight()
      {
         super();
         this.formationMC = new FormationInfoMCOfTowerFight();
         addChild(this.formationMC);
      }
      
      public function setData(param1:FormationData) : void
      {
         this.formationMC.name_txt.text = param1.name;
         this.formationMC.level_txt.text = param1.level.toString();
         this.formationMC.ability_desc.text = param1.desc;
      }
   }
}

