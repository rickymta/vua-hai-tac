package pet.mvc.view
{
   import flash.events.DataEvent;
   import flash.events.MouseEvent;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import pet.mvc.mc.ResetPetWinMC;
   import util.Globalization;
   
   public class ResetPetWin extends PopUpWindow
   {
      
      public static const NAME:String = "ResetPetWin";
      
      public static const RESETPET_TYPE:String = "resetPetType";
      
      public static const TYPE_EGG:int = 1;
      
      public static const TYPE_GOLD:int = 2;
      
      private var currentType:int;
      
      private var hasEggNum:int;
      
      private var hasGold:int;
      
      private var gold_num:int;
      
      private var winMC:ResetPetWinMC;
      
      public function ResetPetWin()
      {
         super(340,205);
         pane.x = 5;
         this.winMC = new ResetPetWinMC();
         pane.addChild(this.winMC);
         this.winMC.btn_cancel.text = Globalization.quxiao;
         this.winMC.btn_ok.text = Globalization.queding;
         this.winMC.label_notice.text = Globalization.getString("pet.36");
         this.currentType = TYPE_EGG;
         this.winMC.btn_egg.addEventListener(MouseEvent.CLICK,this.clickRadio_Handler);
         this.winMC.btn_gold.addEventListener(MouseEvent.CLICK,this.clickRadio_Handler);
         this.winMC.btn_cancel.addEventListener(MouseEvent.CLICK,this.closeWin_Handler);
         this.winMC.btn_ok.addEventListener(MouseEvent.CLICK,this.confirmReset_Handler);
      }
      
      private function confirmReset_Handler(param1:MouseEvent) : void
      {
         if(this.currentType == TYPE_EGG)
         {
            if(this.hasEggNum < 1)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("pet.37"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
            }
            else
            {
               dispatchEvent(new DataEvent(RESETPET_TYPE,false,false,this.currentType.toString()));
            }
         }
         else if(this.currentType == TYPE_GOLD)
         {
            if(this.hasGold < this.gold_num)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("pet.38"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
            }
            else
            {
               dispatchEvent(new DataEvent(RESETPET_TYPE,false,false,this.currentType.toString()));
            }
         }
         this.close();
      }
      
      private function closeWin_Handler(param1:MouseEvent) : void
      {
         this.close();
      }
      
      private function clickRadio_Handler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         switch(param1.currentTarget)
         {
            case this.winMC.btn_egg:
               this.currentType = TYPE_EGG;
               break;
            case this.winMC.btn_gold:
               this.currentType = TYPE_GOLD;
         }
      }
      
      public function setData(param1:String, param2:int, param3:int, param4:int) : void
      {
         this.hasEggNum = param2;
         this.hasGold = param4;
         this.gold_num = param3;
         this.winMC.txt_num.text = param2 + "/" + 1;
         if(param2 < 1)
         {
            this.winMC.txt_num.textColor = 16711680;
         }
         else
         {
            this.winMC.txt_num.textColor = 65280;
         }
         var _loc5_:String = " <font color=\'#00a8ff\' size=\'14\'>  [" + param1 + "]  </font> ";
         this.winMC.btn_egg.setCost(StringUtil.substitute(Globalization.getString("pet.35"),_loc5_));
         var _loc6_:String = StringUtil.substitute(Globalization.getString("pet.11"),"<font color=\'#fff600\'>   " + param3 + "   </font>");
         this.winMC.btn_gold.setCost(_loc6_);
         this.winMC.txt_num.x = this.winMC.btn_egg.width + 10;
         this.winMC.btn_gold.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
      }
   }
}

