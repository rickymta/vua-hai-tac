package integralback.mediator
{
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import integralback.command.IntegralBackCommand;
   import integralback.proxy.IntegralBackProxy;
   import integralback.view.IntegralBackWin;
   import integralback.view.IntegralLittleGroup;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class IntegralBackMediator extends PirateMediator
   {
      
      public static const NAME:String = "integralback.mediator.IntergralBackMediator";
      
      private var costType:int;
      
      private var costValue:int;
      
      private var backValue:Number;
      
      public function IntegralBackMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.integralWin().showHander = this.showHandler;
      }
      
      private function showHandler(param1:Object = null) : void
      {
         sendNotification(NoticeConst.CS_INTEGRAL_INFOGET);
      }
      
      public function integralWin() : IntegralBackWin
      {
         return this.viewComponent as IntegralBackWin;
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var obj:Object = null;
         var tid:int = 0;
         var gid:int = 0;
         var score:int = 0;
         var name:String = null;
         var curBackPercent:int = 0;
         var curComp:IntegralLittleGroup = null;
         var lowCost:String = null;
         var lowReduce:int = 0;
         var lowCostArr:Array = null;
         var midCost:String = null;
         var midReduce:int = 0;
         var midCostArr:Array = null;
         var higCost:String = null;
         var higReduce:int = 0;
         var higCostArr:Array = null;
         var txt:String = null;
         var curtxt:String = null;
         var notification:INotification = param1;
         obj = notification.getBody();
         switch(notification.getName())
         {
            case NoticeConst.INTAGRAL_BACK_TYPE_CLICK:
               tid = int(obj.tid);
               gid = int(obj.gid);
               score = int(obj.score);
               name = obj.name;
               if(tid == 1)
               {
                  lowCost = XmlManager.integralBackXml.children().(@id == gid).attribute("low_cost");
                  lowReduce = int(XmlManager.integralBackXml.children().(@id == gid).attribute("low_reduction"));
                  lowCostArr = lowCost.split("|");
                  this.costType = int(lowCostArr[0]);
                  this.costValue = int(lowCostArr[1]);
                  this.backValue = Math.floor(score * (lowReduce / 100));
                  curBackPercent = lowReduce;
               }
               else if(tid == 2)
               {
                  midCost = XmlManager.integralBackXml.children().(@id == gid).attribute("middle_cost");
                  midReduce = int(XmlManager.integralBackXml.children().(@id == gid).attribute("middle_reduction"));
                  midCostArr = midCost.split("|");
                  this.costType = int(midCostArr[0]);
                  this.costValue = int(midCostArr[1]);
                  this.backValue = Math.floor(score * (midReduce / 100));
                  curBackPercent = midReduce;
               }
               else
               {
                  higCost = XmlManager.integralBackXml.children().(@id == gid).attribute("high_cost");
                  higReduce = int(XmlManager.integralBackXml.children().(@id == gid).attribute("high_reduction"));
                  higCostArr = higCost.split("|");
                  this.costType = int(higCostArr[0]);
                  this.costValue = int(higCostArr[1]);
                  this.backValue = Math.floor(score * (higReduce / 100));
                  curBackPercent = higReduce;
               }
               if(this.costType == 1)
               {
                  if(MainData.getInstance().userData.gold_num < this.costValue)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("Gl.25"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
                  txt = StringUtil.substitute(Globalization.getString("integralBackModule.2"),this.costValue,Globalization.getString("Gl.43"),name,this.backValue,curBackPercent);
                  PopUpCenter.confirmWin(txt,function okfun():void
                  {
                     sendNotification(NoticeConst.CS_INTEGRAL_GETSCORE_BACK,{
                        "gd":gid,
                        "td":tid,
                        "costT":costType,
                        "cost":costValue,
                        "ne":name
                     });
                  },null,0,true);
               }
               else if(this.costType == 2)
               {
                  if(MainData.getInstance().userData.belly_num < this.costValue)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("servicechallengeworship.5"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
                  curtxt = StringUtil.substitute(Globalization.getString("integralBackModule.2"),this.costValue,Globalization.getString("Gl.44"),name,this.backValue,curBackPercent);
                  PopUpCenter.confirmWin(curtxt,function okfun():void
                  {
                     sendNotification(NoticeConst.CS_INTEGRAL_GETSCORE_BACK,{
                        "gd":gid,
                        "td":tid,
                        "costT":costType,
                        "cost":costValue,
                        "ne":name
                     });
                  },null,0,true);
               }
               break;
            case NoticeConst.SC_INTEGRAL_INFOGET:
               this.integralWin().initData(obj);
               break;
            case NoticeConst.SC_INTEGRAL_GETSCORE_BACK:
               curComp = this.integralWin().getChildByName("comp" + int(obj)) as IntegralLittleGroup;
               curComp.lowBackBtn.enabled = false;
               curComp.hightBackBtn.enabled = false;
               curComp.middleBackBtn.enabled = false;
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.INTAGRAL_BACK_TYPE_CLICK,NoticeConst.SC_INTEGRAL_INFOGET,NoticeConst.SC_INTEGRAL_GETSCORE_BACK];
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_INTEGRAL_INFOGET,IntegralBackCommand);
         facade.registerCommand(NoticeConst.CS_INTEGRAL_GETSCORE_BACK,IntegralBackCommand);
         facade.registerProxy(new IntegralBackProxy());
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(IntegralBackProxy.NAME);
         facade.removeCommand(NoticeConst.CS_INTEGRAL_INFOGET);
         facade.removeCommand(NoticeConst.CS_INTEGRAL_GETSCORE_BACK);
         super.onRemove();
      }
   }
}

