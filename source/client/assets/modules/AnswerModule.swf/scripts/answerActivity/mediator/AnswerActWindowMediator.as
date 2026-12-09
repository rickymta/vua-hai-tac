package answerActivity.mediator
{
   import answerActivity.command.AnswerCommand;
   import answerActivity.proxy.AnswerProxy;
   import answerActivity.view.AnswerActWindow;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.PirateMediator;
   import game.items.ItemManager;
   import game.manager.XmlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.NoticeConst;
   import mmo.ext.color.ColorLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.event.TabEvent;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class AnswerActWindowMediator extends PirateMediator
   {
      
      public static const NAME:String = "AnswerActWindowMediator";
      
      private var questionId:int;
      
      private var _answerWindow:AnswerActWindow;
      
      private var wrongNum:int;
      
      public function AnswerActWindowMediator(param1:Object = null)
      {
         this._answerWindow = param1 as AnswerActWindow;
         super(NAME,this._answerWindow);
         this._answerWindow.showHander = this.showHandler;
         this._answerWindow.confirmBtn.addEventListener(MouseEvent.CLICK,this.onClickHandler);
         this._answerWindow.tab.addEventListener(TabEvent.Tab_IndexChange,this.tabHandler);
      }
      
      private function showHandler(param1:Object) : void
      {
         sendNotification(NoticeConst.TOGET_ANSWER_INFO);
      }
      
      private function tabHandler(param1:Event) : void
      {
         if(this._answerWindow.tab.selectedIndex == 0)
         {
            this._answerWindow.awardLbCon.visible = true;
            this._answerWindow.itemContent.visible = false;
         }
         else
         {
            this._answerWindow.awardLbCon.visible = false;
            this._answerWindow.itemContent.visible = true;
         }
      }
      
      private function onClickHandler(param1:MouseEvent) : void
      {
         if(this._answerWindow.answerType == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("answerAct.7"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(this.wrongNum == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("answerAct.8"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         sendNotification(NoticeConst.ANSER_QUESTION,{
            "queId":this.questionId,
            "ansId":this._answerWindow.answerType
         });
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.RE_TOGET_ANSWER_INFO,NoticeConst.RE_ANSER_QUESTION];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Object = null;
         switch(param1.getName())
         {
            case NoticeConst.RE_TOGET_ANSWER_INFO:
               _loc2_ = param1.getBody();
               this.updataInfo(_loc2_);
               break;
            case NoticeConst.RE_ANSER_QUESTION:
               _loc3_ = param1.getBody();
               this.updataAnswerTxtContent(_loc3_.questionid);
               this.updataAnswerCount(_loc3_.count,_loc3_.curcount);
               this.updataAwardContent(_loc3_.answerinfo);
               this._answerWindow.answerType = 0;
               this._answerWindow.upRadioBtn.isCheck = false;
               this._answerWindow.middleRadioBtn.isCheck = false;
               this._answerWindow.downRadioBtn.isCheck = false;
         }
      }
      
      private function updataInfo(param1:Object) : void
      {
         this.updataAnswerCount(param1.count,param1.curcount);
         this.updataAnswerTxtContent(param1.questionid);
         this.updataAwardContent(param1.answerinfo);
      }
      
      private function updataAwardContent(param1:Object) : void
      {
         var _loc7_:* = undefined;
         var _loc8_:String = null;
         var _loc9_:String = null;
         var _loc10_:String = null;
         var _loc2_:Array = [];
         var _loc3_:Array = [];
         var _loc4_:String = Globalization.getString("answerAct.9");
         var _loc5_:String = Globalization.getString("answerAct.14");
         var _loc6_:Boolean = Boolean(param1);
         for(_loc7_ in param1)
         {
            _loc2_.push(param1[_loc7_].prize_id);
            _loc3_.push(param1[_loc7_].isok);
         }
         if(_loc2_.length == 0)
         {
            this._answerWindow.awardLbCon.lab1.text = Globalization.getString("answerAct.10");
            this._answerWindow.awardLbCon.lab2.text = "";
            this._answerWindow.awardLbCon.lab3.text = "";
         }
         else
         {
            if(_loc2_[0])
            {
               _loc8_ = this.getAwardTxt(int(_loc2_[0]));
               if(_loc3_[0])
               {
                  _loc8_ = "1." + _loc4_ + _loc8_;
               }
               else
               {
                  _loc8_ = "1." + _loc5_ + _loc8_;
               }
               this._answerWindow.awardLbCon.lab1.text = _loc8_;
               this._answerWindow.awardLbCon.lab2.text = "";
               this._answerWindow.awardLbCon.lab3.text = "";
            }
            if(_loc2_[1])
            {
               _loc9_ = this.getAwardTxt(int(_loc2_[1]));
               if(_loc3_[1])
               {
                  _loc9_ = "2." + _loc4_ + _loc9_;
               }
               else
               {
                  _loc9_ = "2." + _loc5_ + _loc9_;
               }
               this._answerWindow.awardLbCon.lab2.text = _loc9_;
               this._answerWindow.awardLbCon.lab3.text = "";
            }
            if(_loc2_[2])
            {
               _loc10_ = this.getAwardTxt(int(_loc2_[2]));
               if(_loc3_[2])
               {
                  _loc10_ = "3." + _loc4_ + _loc10_;
               }
               else
               {
                  _loc10_ = "3." + _loc5_ + _loc10_;
               }
               this._answerWindow.awardLbCon.lab3.text = _loc10_;
            }
         }
      }
      
      private function getAwardTxt(param1:int) : String
      {
         var txt:String = null;
         var belly:String = null;
         var experience:String = null;
         var prestige:String = null;
         var gold:String = null;
         var execution:String = null;
         var elementStone:String = null;
         var energyStone:String = null;
         var item:String = null;
         var itemArr:Array = null;
         var itemId:String = null;
         var itemNum:int = 0;
         var itema:* = undefined;
         var prizeId:int = param1;
         txt = "";
         belly = XmlManager.answerPrize.children().(@id == prizeId).attribute("belly");
         experience = XmlManager.answerPrize.children().(@id == prizeId).attribute("experience");
         prestige = XmlManager.answerPrize.children().(@id == prizeId).attribute("prestige");
         gold = XmlManager.answerPrize.children().(@id == prizeId).attribute("gold");
         execution = XmlManager.answerPrize.children().(@id == prizeId).attribute("execution");
         elementStone = XmlManager.answerPrize.children().(@id == prizeId).attribute("elementStone");
         energyStone = XmlManager.answerPrize.children().(@id == prizeId).attribute("energyStone");
         item = XmlManager.answerPrize.children().(@id == prizeId).attribute("item");
         if(belly != "")
         {
            txt = txt + int(belly) + Globalization.getString("Gl.44") + Globalization.getString("answerAct.6");
         }
         if(experience != "")
         {
            txt += int(experience) + Globalization.getString("Globalization.13") + Globalization.getString("answerAct.6");
         }
         if(prestige != "")
         {
            txt += int(prestige) + Globalization.getString("Globalization.14");
         }
         if(gold != "")
         {
            txt += int(gold) + Globalization.getString("Gl.43");
         }
         if(execution != "")
         {
            txt += int(execution) + Globalization.getString("Globalization.xingdongli");
         }
         if(elementStone != "")
         {
            txt += int(elementStone) + Globalization.getString("split.24");
         }
         if(energyStone != "")
         {
            txt += int(energyStone) + Globalization.getString("split.25");
         }
         if(item != "")
         {
            itemArr = item.split("|");
            itemId = itemArr[0];
            itemNum = int(itemArr[1]);
            itema = ItemManager.getInstance().getItemTemplate(itemId);
            txt += itema.name;
         }
         return txt;
      }
      
      private function updataAnswerTxtContent(param1:int) : void
      {
         var question:String = null;
         var answerA:String = null;
         var answerB:String = null;
         var answerC:String = null;
         var queId:int = param1;
         this.questionId = queId;
         question = XmlManager.questionsXml.children().(@id == queId).attribute("question");
         answerA = XmlManager.questionsXml.children().(@id == queId).attribute("answerA");
         answerB = XmlManager.questionsXml.children().(@id == queId).attribute("answerB");
         answerC = XmlManager.questionsXml.children().(@id == queId).attribute("answerC");
         this._answerWindow.itemConLb.htmlText = question;
         this._answerWindow.oneLb.text = "A：" + answerA;
         this._answerWindow.secLb.text = "B：" + answerB;
         this._answerWindow.thrLb.text = "C：" + answerC;
      }
      
      private function updataAnswerCount(param1:int, param2:int) : void
      {
         this.wrongNum = param1;
         var _loc3_:String = Globalization.getString("answerAct.11");
         this._answerWindow.leftNumTodayLb.text = StringUtil.substitute(_loc3_,param1);
         var _loc4_:String = Globalization.getString("answerAct.12");
         var _loc5_:int = int(XmlManager.answerAct.children().attribute("addTimes"));
         var _loc6_:String = XmlManager.answerAct.children().attribute("addPrize");
         var _loc7_:Array = _loc6_.split("|");
         var _loc8_:String = _loc7_[0];
         var _loc9_:* = ItemManager.getInstance().getItemTemplate(_loc8_);
         switch(_loc9_.quality)
         {
            case 1:
               _loc3_ = MessageReceive.addColorId(_loc9_.name,MessageReceive.parseColor(ColorLib.white));
               break;
            case 2:
               _loc3_ = MessageReceive.addColorId(_loc9_.name,MessageReceive.parseColor(45056));
               break;
            case 3:
               _loc3_ = MessageReceive.addColorId(_loc9_.name,MessageReceive.parseColor(43263));
               break;
            case 4:
               _loc3_ = MessageReceive.addColorId(_loc9_.name,MessageReceive.parseColor(ColorLib.orange));
               break;
            case 5:
               _loc3_ = MessageReceive.addColorId(_loc9_.name,MessageReceive.parseColor(12255232));
               break;
            case 6:
               _loc3_ = MessageReceive.addColorId(_loc9_.name,MessageReceive.parseColor(16515327));
               break;
            case 7:
               _loc3_ = MessageReceive.addColorId(_loc9_.name,MessageReceive.parseColor(16739584));
         }
         this._answerWindow.totelNumLb.htmlText = StringUtil.substitute(_loc4_,_loc5_,_loc3_,param2,_loc5_);
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new AnswerProxy());
         facade.registerCommand(NoticeConst.TOGET_ANSWER_INFO,AnswerCommand);
         facade.registerCommand(NoticeConst.ANSER_QUESTION,AnswerCommand);
         facade.registerCommand(NoticeConst.CS_ADD_CARD_NUM,AnswerCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(AnswerProxy.NAME);
         facade.removeCommand(NoticeConst.TOGET_ANSWER_INFO);
         facade.removeCommand(NoticeConst.ANSER_QUESTION);
         facade.removeCommand(NoticeConst.CS_ADD_CARD_NUM);
      }
   }
}

