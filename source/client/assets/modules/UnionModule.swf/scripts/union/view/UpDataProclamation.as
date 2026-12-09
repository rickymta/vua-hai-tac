package union.view
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.input.TextArea;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class UpDataProclamation extends PopUpWindow
   {
      
      public static const PLACARD:String = "PLACARD";
      
      public static const DECLARATION:String = "DECLARATION";
      
      private var textArea:TextArea;
      
      private var submitBtn:Button;
      
      private var cancelBtn:Button;
      
      private var flag:Boolean;
      
      private var maxTF:Label;
      
      public function UpDataProclamation(param1:Boolean = false)
      {
         var textFormat:TextFormat;
         var info:Label = null;
         var onChange:Function = null;
         var _flag:Boolean = param1;
         onChange = function(param1:Event):void
         {
            textArea.text = textArea.text.replace("\n","").replace("\r","");
         };
         this.flag = _flag;
         super(300,200);
         this.isLive = true;
         this.allowDrag = true;
         if(!this.flag)
         {
            this.title = Globalization.gonghuigonggao;
            info = new Label(Globalization.gonggaoinfo,TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         }
         else
         {
            this.title = Globalization.gonghuixuanyan;
            info = new Label(Globalization.xuanyaninfo,TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         }
         info.x = 10;
         info.y = 35;
         addChild(info);
         textFormat = TextFormatLib.format_0xfff5ce_12px;
         textFormat.align = "left";
         this.textArea = new TextArea("",275,95,textFormat);
         this.textArea.maxChars = 80;
         this.textArea.x = 10;
         this.textArea.y = 60;
         this.textArea.addEventListener(Event.CHANGE,onChange);
         this.addChild(this.textArea);
         this.submitBtn = new Button(Globalization.queding,null,75);
         this.submitBtn.x = 60;
         this.submitBtn.y = 160;
         this.addChild(this.submitBtn);
         this.cancelBtn = new Button(Globalization.quxiao,null,75);
         this.cancelBtn.x = 160;
         this.cancelBtn.y = 160;
         this.addChild(this.cancelBtn);
         this.maxTF = new Label(Globalization.zishuxianzhi,TextFormatLib.format_0xFF0000_12px,[FilterLib.glow_0x272727]);
         this.maxTF.x = 215;
         this.maxTF.y = 35;
         this.addChild(this.maxTF);
         this.addEventListener(MouseEvent.CLICK,this.onMouseClickHandler);
      }
      
      public function setProclamation(param1:String) : void
      {
         this.textArea.text = param1;
      }
      
      private function onMouseClickHandler(param1:MouseEvent) : void
      {
         if(param1.target == this.submitBtn)
         {
            if(!this.flag)
            {
               if(this.textArea.text != "")
               {
                  if(this.textArea.text.length > 80)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.gonggaoerr});
                     return;
                  }
                  AppFacade.instance.sendNotification(NoticeConst.UNION_UPDATEPOST,this.textArea.text);
                  PopUpCenter.removePopUp(UpDataProclamation.PLACARD);
               }
               else
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.gonggaokong});
               }
            }
            else if(this.textArea.text != "")
            {
               if(this.textArea.text.length > 80)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.xuanyanerr});
                  return;
               }
               AppFacade.instance.sendNotification(NoticeConst.UNION_UPDATESLOGAN,this.textArea.text);
               PopUpCenter.removePopUp(UpDataProclamation.DECLARATION);
            }
            else
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.xuanyankong});
            }
         }
         else if(param1.target == this.cancelBtn)
         {
            if(!this.flag)
            {
               PopUpCenter.removePopUp(UpDataProclamation.PLACARD);
            }
            else
            {
               PopUpCenter.removePopUp(UpDataProclamation.DECLARATION);
            }
         }
      }
   }
}

