package warena.MVC.view.component
{
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import warena.MVC.model.ArenaMainDataProxy;
   
   public class ArenaBattleCDTimerUI extends UISprite
   {
      
      private var CDInfo:Label;
      
      private var cdTimer:TimeCount;
      
      private var lastCoolDownTime:Number;
      
      public var clearPlayCDTime:Button;
      
      public function ArenaBattleCDTimerUI()
      {
         super();
         this.cdTimer = new TimeCount();
         this.addUI();
      }
      
      public function setLeftTime(param1:uint) : void
      {
         if(param1 > 0)
         {
            this.clearPlayCDTime.visible = true;
            this.CDInfo.visible = true;
            this.cdTimer.start(param1,this.handleSecond,this.handleComplete);
         }
         else if(this.cdTimer)
         {
            this.cdTimer.stop();
            this.CDInfo.text = "00:00";
            this.clearPlayCDTime.visible = false;
            this.CDInfo.visible = false;
         }
      }
      
      private function handleSecond() : void
      {
         var _loc1_:uint = 0;
         var _loc2_:uint = 0;
         var _loc3_:String = null;
         var _loc4_:String = null;
         var _loc5_:ArenaMainDataProxy = AppFacade.instance.retrieveProxy(ArenaMainDataProxy.NAME) as ArenaMainDataProxy;
         if(_loc5_)
         {
            _loc5_.arenaModel.refreshCD();
            if(_loc5_.arenaModel.coolDownTime > 0)
            {
               _loc1_ = Math.floor(_loc5_.arenaModel.coolDownTime / 60);
               _loc2_ = _loc5_.arenaModel.coolDownTime - _loc1_ * 60;
               _loc3_ = _loc1_ < 10 ? "0" + _loc1_.toString() : _loc1_.toString();
               _loc4_ = _loc2_ < 10 ? "0" + _loc2_.toString() : _loc2_.toString();
               if(this.CDInfo)
               {
                  this.CDInfo.text = _loc3_ + ":" + _loc4_;
               }
            }
            else
            {
               this.setLeftTime(0);
            }
         }
      }
      
      private function handleComplete() : void
      {
         this.CDInfo.text = "00:00";
         this.clearPlayCDTime.visible = false;
         this.CDInfo.visible = false;
      }
      
      private function addUI() : void
      {
         if(!this.clearPlayCDTime)
         {
            this.clearPlayCDTime = new Button("",null,120,UIManager.getMultiUISkin("btn_CD"));
            this.clearPlayCDTime.x = 45;
            this.clearPlayCDTime.y = 3;
            this.clearPlayCDTime.width = 50;
            this.clearPlayCDTime.height = 100;
         }
         if(!this.clearPlayCDTime.parent)
         {
            this.addChild(this.clearPlayCDTime);
         }
         if(!this.CDInfo)
         {
            this.CDInfo = new Label("00:00",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         }
         if(!this.CDInfo.parent)
         {
            this.addChild(this.CDInfo);
         }
      }
      
      private function removeUI() : void
      {
      }
   }
}

