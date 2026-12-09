package team.ui
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   
   public class CtrlMember extends Sprite
   {
      
      public static var LEADER:uint = 2;
      
      public static var GIRL:uint = 0;
      
      public static var BOY:uint = 1;
      
      private var _lblLevel:Label;
      
      public var lblName:Label;
      
      public var fightPoint:Label;
      
      public var btnUp:Button;
      
      public var btnDown:Button;
      
      public var btnKick:Button;
      
      public var uid:int;
      
      public var order:int;
      
      private var _headIcoState:uint = 0;
      
      private var boy:UISkin;
      
      private var girl:UISkin;
      
      private var leader:UISkin;
      
      public var fightforce:Label;
      
      public function CtrlMember()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("text_bg");
         _loc1_.width = 300;
         _loc1_.height = 27;
         addChild(_loc1_);
         this.boy = UIManager.getUISkin("boy");
         addChild(this.boy);
         this.girl = UIManager.getUISkin("girl");
         addChild(this.girl);
         this.leader = UIManager.getUISkin("leader");
         addChild(this.leader);
         this.boy.visible = this.girl.visible = this.leader.visible = false;
         this._lblLevel = new Label("",TextFormatLib.format_0xffb932_12px);
         this._lblLevel.x = 25;
         addChild(this._lblLevel);
         this.lblName = new Label("",TextFormatLib.format_0xffb932_12px);
         this.lblName.x = 75;
         addChild(this.lblName);
         this.fightforce = new Label("",TextFormatLib.format_0xFFF600_12px);
         this.fightforce.x = 240;
         addChild(this.fightforce);
         this.btnUp = new Button("",null,13,UIManager.getMultiUISkin("btn_up"));
         this.btnUp.x = 165;
         this.btnUp.y = 5;
         addChild(this.btnUp);
         this.btnDown = new Button("",null,13,UIManager.getMultiUISkin("btn_down"));
         this.btnDown.x = 185;
         this.btnDown.y = 5;
         addChild(this.btnDown);
         this.btnKick = new Button("",null,13,UIManager.getMultiUISkin("btn_del"));
         this.btnKick.x = 205;
         this.btnKick.y = 7;
         addChild(this.btnKick);
      }
      
      public function get lblLevel() : Label
      {
         return this._lblLevel;
      }
      
      public function get headIcoState() : uint
      {
         return this._headIcoState;
      }
      
      public function showHeadIcoByState(param1:uint) : void
      {
         switch(param1)
         {
            case LEADER:
               this.showLeader();
               break;
            case BOY:
               this.showBoy();
               break;
            case GIRL:
               this.showGirl();
         }
      }
      
      public function showLeader() : void
      {
         this.boy.visible = this.girl.visible = false;
         this.leader.visible = true;
         this._headIcoState = LEADER;
      }
      
      public function showGirl() : void
      {
         this.boy.visible = this.leader.visible = false;
         this.girl.visible = true;
         this._headIcoState = GIRL;
      }
      
      public function showBoy() : void
      {
         this.leader.visible = this.girl.visible = false;
         this.boy.visible = true;
         this._headIcoState = BOY;
      }
   }
}

