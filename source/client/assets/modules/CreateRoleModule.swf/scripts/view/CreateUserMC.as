package view
{
   import flash.text.TextFieldType;
   import game.Environment;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.tab.TabButton;
   import mmo.utils.Guid;
   import util.Globalization;
   
   public class CreateUserMC extends UISprite
   {
      
      public var btn_sailor:TabButton;
      
      public var btn_musician:TabButton;
      
      public var btn_sniper:TabButton;
      
      public var btn_soldier:TabButton;
      
      public var btn_summoner:TabButton;
      
      public var btn_swordsman:TabButton;
      
      public var txt_input:Label;
      
      public var btn_random:Button;
      
      public var btn_enterGame:Button;
      
      public function CreateUserMC()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("m_createU_mc");
         _loc1_.x = 10;
         _loc1_.y = 20;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("createUser_bg");
         _loc1_.x = 1015;
         _loc1_.y = 13;
         addChild(_loc1_);
         var _loc2_:String = Guid.getUID();
         this.btn_summoner = new TabButton("",UIManager.getMultiUISkin("btn_summoner"),_loc2_);
         this.btn_summoner.x = 0;
         this.btn_summoner.y = 63;
         this.btn_summoner.name = "2";
         addChild(this.btn_summoner);
         this.btn_swordsman = new TabButton("",UIManager.getMultiUISkin("btn_swordsman"),_loc2_);
         this.btn_swordsman.x = 195;
         this.btn_swordsman.y = 155;
         this.btn_swordsman.name = "6";
         addChild(this.btn_swordsman);
         this.btn_musician = new TabButton("",UIManager.getMultiUISkin("btn_musician"),_loc2_);
         this.btn_musician.x = 392;
         this.btn_musician.y = 193;
         this.btn_musician.name = "3";
         addChild(this.btn_musician);
         this.btn_soldier = new TabButton("",UIManager.getMultiUISkin("btn_soldier"),_loc2_);
         this.btn_soldier.x = 599;
         this.btn_soldier.y = 193;
         this.btn_soldier.name = "1";
         addChild(this.btn_soldier);
         this.btn_sniper = new TabButton("",UIManager.getMultiUISkin("btn_sniper"),_loc2_);
         this.btn_sniper.x = 806;
         this.btn_sniper.y = 155;
         this.btn_sniper.name = "5";
         addChild(this.btn_sniper);
         this.btn_sailor = new TabButton("",UIManager.getMultiUISkin("btn_sailor"),_loc2_);
         this.btn_sailor.x = 1004;
         this.btn_sailor.y = 63;
         this.btn_sailor.name = "4";
         addChild(this.btn_sailor);
         var _loc3_:UISkin = UIManager.getUISkin("txt_name_input_bg");
         _loc3_.x = 434;
         _loc3_.y = 588;
         addChild(_loc3_);
         this.txt_input = new Label("",TextFormatLib.format_0xFFEDB5_16px,null,false,true);
         this.txt_input.type = TextFieldType.INPUT;
         if(!Environment.loadingParams.hasOwnProperty("maxChars"))
         {
            this.txt_input.maxChars = 6;
         }
         else
         {
            this.txt_input.maxChars = Environment.loadingParams.maxChars;
         }
         addChild(this.txt_input);
         this.txt_input.x = 489;
         this.txt_input.y = 594;
         this.txt_input.width = 160;
         this.txt_input.height = 22;
         this.btn_random = new Button("",null,35,UIManager.getMultiUISkin("btn_randomName"));
         this.btn_random.x = 600;
         this.btn_random.y = 587;
         this.btn_random.setToolTip(Globalization.getString("createRole.1"));
         addChild(this.btn_random);
         this.btn_enterGame = new Button("",null,181,UIManager.getMultiUISkin("btn_enterGame"));
         this.btn_enterGame.x = 645;
         this.btn_enterGame.y = 580;
         addChild(this.btn_enterGame);
      }
   }
}

