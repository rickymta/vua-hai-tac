package pet.mvc.view.deputyCompound
{
   import flash.display.MovieClip;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.data.MainData;
   import game.data.pet.PetData;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.modules.town.view.PetAvatar;
   import game.mvc.AppFacade;
   import mmo.ext.color.ColorLib;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.utils.CountTimer;
   import pet.mvc.proxy.DeputyPetProxy;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class CompoundPane extends UISprite
   {
      
      public var timeTxt:Label;
      
      public var timeCD:Label;
      
      public var petLeftModle:PetAvatar;
      
      public var petRightModle:PetAvatar;
      
      public var compoundBtn:Button;
      
      public var compoundTenBtn:Button;
      
      public var costBelly:Label;
      
      private var cd_timer:Timer;
      
      public var btn_cd:Button;
      
      public var effect:MovieClip;
      
      public function CompoundPane()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("compoundBg");
         _loc1_.x = -6;
         _loc1_.y = -5;
         _loc1_.setSize(453,372);
         addChild(_loc1_);
         this.cd_timer = new Timer(1000);
         this.cd_timer.addEventListener(TimerEvent.TIMER,this.timerChange_Handler);
         var _loc2_:UISkin = UIManager.getUISkin("petmodule_petrolebg");
         _loc2_.x = 7;
         _loc2_.y = 65;
         addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("petmodule_petrolebg");
         _loc3_.x = 275;
         _loc3_.y = 65;
         addChild(_loc3_);
         this.petLeftModle = new PetAvatar();
         this.petLeftModle.x = 71;
         this.petLeftModle.y = 195;
         this.addChild(this.petLeftModle);
         this.petRightModle = new PetAvatar();
         this.petRightModle.x = 339;
         this.petRightModle.y = 195;
         this.addChild(this.petRightModle);
         this.timeTxt = new Label(Globalization.getString("deputyPet.10"),TextFormatLib.format_0xFF0000_12px,[FilterLib.glow_0x272727]);
         this.timeTxt.x = 170;
         this.timeTxt.y = 265;
         addChild(this.timeTxt);
         this.timeCD = new Label("",TextFormatLib.format_0xFF0000_12px,[FilterLib.glow_0x272727]);
         this.timeCD.x = 230;
         this.timeCD.y = 265;
         addChild(this.timeCD);
         this.btn_cd = new Button("",TextFormatLib.format_Verdana_0x00FF00_12px,15,UIManager.getMultiUISkin("btn_CD"));
         this.btn_cd.x = 295;
         this.btn_cd.y = 268;
         this.btn_cd.visible = false;
         addChild(this.btn_cd);
         var _loc4_:Label = new Label(Globalization.getString("deputyPet.11"),TextFormatLib.format_0xFFF000_12px,[FilterLib.glow_0x272727]);
         _loc4_.x = 170;
         _loc4_.y = 295;
         addChild(_loc4_);
         this.costBelly = new Label("",TextFormatLib.format_0xFFF000_12px,[FilterLib.glow_0x272727]);
         this.costBelly.x = 230;
         this.costBelly.y = 295;
         addChild(this.costBelly);
         this.compoundBtn = new Button(Globalization.getString("deputyPet.12"),TextFormatLib.format_0xFFB932_12px,80,UIManager.getMultiUISkin("button_big"));
         this.compoundBtn.x = 186;
         this.compoundBtn.y = 121;
         addChild(this.compoundBtn);
         this.compoundTenBtn = new Button(Globalization.getString("deputyPet.13"),TextFormatLib.format_0xFFB932_12px,80,UIManager.getMultiUISkin("button_big"));
         this.compoundTenBtn.x = 186;
         this.compoundTenBtn.y = 161;
         addChild(this.compoundTenBtn);
         this.effect = AssetManager.getMc("roleanimation");
         this.effect.x = 218;
         this.effect.y = 177;
         this.effect.stop();
         this.effect.visible = false;
         addChild(this.effect);
         var _loc5_:Label = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc5_.x = 26;
         _loc5_.y = 320;
         _loc5_.htmlText = Globalization.getString("deputyPet.14");
         addChild(_loc5_);
      }
      
      public function setTime() : void
      {
         var _loc1_:DeputyPetProxy = AppFacade.instance.retrieveProxy(DeputyPetProxy.NAME) as DeputyPetProxy;
         var _loc2_:Number = TimeManager.getInstance().getTime() / 1000;
         var _loc3_:Number = MainData.getInstance().petDeputyData.cd_time - _loc2_;
         if(_loc3_ > 0)
         {
            this.timeCD.text = CountTimer.formatTime(_loc3_,CountTimer.showType_hour_minutes_seconds);
            this.cd_timer.reset();
            this.cd_timer.start();
            this.btn_cd.visible = true;
         }
         else
         {
            this.cd_timer.stop();
            this.timeCD.text = "00:00:00";
            this.btn_cd.visible = false;
            MainData.getInstance().petDeputyData.cd_status = "F";
         }
         if(MainData.getInstance().petDeputyData.cd_status == "F")
         {
            this.timeCD.textColor = 65280;
         }
         else
         {
            this.timeCD.textColor = ColorLib.red;
         }
      }
      
      private function timerChange_Handler(param1:TimerEvent) : void
      {
         var _loc2_:int = MainData.getInstance().petDeputyData.cd_time - TimeManager.getInstance().getTime() / 1000;
         if(_loc2_ <= 0)
         {
            this.cd_timer.stop();
            this.cd_timer.reset();
            this.timeCD.text = "00:00:00";
            this.btn_cd.visible = false;
            this.timeCD.textColor = 65280;
            MainData.getInstance().petDeputyData.cd_status = "F";
         }
         else
         {
            this.timeCD.text = CountTimer.formatTime(_loc2_,CountTimer.showType_hour_minutes_seconds);
         }
      }
      
      public function setPetData(param1:PetData, param2:Boolean) : void
      {
         if(param2)
         {
            this.petLeftModle && this.petLeftModle.body && this.petLeftModle.body.dispose();
            this.petLeftModle && (this.petLeftModle.body = null);
            this.petLeftModle.init(int(param1.action_tempID));
            this.petLeftModle.x = 71;
            this.petLeftModle.y = 195;
            if(param1.petUIoffset.length == 2)
            {
               if(int(param1.petUIoffset[0]) > 10000)
               {
                  this.petLeftModle.x -= int(param1.petUIoffset[0]) - 10000;
               }
               else
               {
                  this.petLeftModle.x += int(param1.petUIoffset[0]);
               }
               if(int(param1.petUIoffset[1]) > 10000)
               {
                  this.petLeftModle.y -= int(param1.petUIoffset[1] - 10000);
               }
               else
               {
                  this.petLeftModle.y += int(param1.petUIoffset[1]);
               }
            }
         }
         else
         {
            this.petRightModle && this.petRightModle.body && this.petRightModle.body.dispose();
            this.petRightModle && (this.petRightModle.body = null);
            this.petRightModle.init(int(param1.action_tempID));
            this.petRightModle.x = 339;
            this.petRightModle.y = 195;
            if(param1.petUIoffset.length == 2)
            {
               if(int(param1.petUIoffset[0]) > 10000)
               {
                  this.petRightModle.x -= int(param1.petUIoffset[0]) - 10000;
               }
               else
               {
                  this.petRightModle.x += int(param1.petUIoffset[0]);
               }
               if(int(param1.petUIoffset[1]) > 10000)
               {
                  this.petRightModle.y -= int(param1.petUIoffset[1] - 10000);
               }
               else
               {
                  this.petRightModle.y += int(param1.petUIoffset[1]);
               }
            }
         }
      }
   }
}

