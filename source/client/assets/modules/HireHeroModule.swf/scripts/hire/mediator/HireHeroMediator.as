package hire.mediator
{
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import hire.command.HireHeroCommand;
   import hire.proxy.HireHeroProxy;
   import hire.view.HeroCanHireWin;
   import hire.view.HireHeroWin;
   import hire.view.comp.MyHireHeroOneComp;
   import hire.view.comp.UnionHireOneComp;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class HireHeroMediator extends PirateMediator
   {
      
      public static const NAME:String = "HireHeroMediator";
      
      private var curHid:int;
      
      private var curSlotIndex:int;
      
      private var replaceNum:int;
      
      private var curUnionComp:UnionHireOneComp = new UnionHireOneComp();
      
      public function HireHeroMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.view.showHander = this.showHander;
      }
      
      private function showHander(param1:Object) : void
      {
         sendNotification(NoticeConst.CS_PEAKEDNESS_HIRE_GETUSERUPLOADINFO);
      }
      
      public function get view() : HireHeroWin
      {
         return viewComponent as HireHeroWin;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_PEAKEDNESS_HIRE_BUYNEWSLOT,NoticeConst.SC_PEAKEDNESS_HIRE_GETGUILDHEROINFO,NoticeConst.SC_PEAKEDNESS_HIRE_GETHERODETAILINFO,NoticeConst.SC_PEAKEDNESS_HIRE_GETHEROREWARD,NoticeConst.SC_PEAKEDNESS_HIRE_GETUSERUPLOADINFO,NoticeConst.SC_PEAKEDNESS_HIRE_RENTHERO,NoticeConst.SC_PEAKEDNESS_HIRE_REPLACEHERO,NoticeConst.SC_PEAKEDNESS_HIRE_SETMESSAGE,NoticeConst.TO_SELECT_HIRE_HERO_SLOTINDEX,NoticeConst.TO_SELECT_HIRE_HERO_HID,NoticeConst.TO_SET_MY_WORD_HIRE,NoticeConst.TO_OPEN_SLOTNUM_HIRE,NoticeConst.TO_HIREHERO_REFRESH,NoticeConst.TO_RENTHERO_HIRE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var okFun:Function;
         var curObj:Object = null;
         var curMsg:String = null;
         var curComp:MyHireHeroOneComp = null;
         var ob:Object = null;
         var txt:String = null;
         var dataArr:Array = null;
         var notification:INotification = param1;
         curObj = notification.getBody();
         switch(notification.getName())
         {
            case NoticeConst.SC_PEAKEDNESS_HIRE_BUYNEWSLOT:
               break;
            case NoticeConst.SC_PEAKEDNESS_HIRE_GETGUILDHEROINFO:
               if(curObj.arr.totalpage != 0)
               {
                  dataArr = curObj.arr;
                  this.view.unionComp.setData(dataArr);
                  this.view.unionComp.visible = true;
                  this.view.noHeroLb.visible = false;
               }
               else
               {
                  this.view.unionComp.visible = false;
                  this.view.noHeroLb.visible = true;
               }
               break;
            case NoticeConst.SC_PEAKEDNESS_HIRE_GETHERODETAILINFO:
            case NoticeConst.SC_PEAKEDNESS_HIRE_GETHEROREWARD:
               break;
            case NoticeConst.SC_PEAKEDNESS_HIRE_GETUSERUPLOADINFO:
               this.view.myComp.initCompItem(curObj);
               break;
            case NoticeConst.SC_PEAKEDNESS_HIRE_RENTHERO:
               break;
            case NoticeConst.SC_PEAKEDNESS_HIRE_REPLACEHERO:
               if(PopUpCenter.containsWin(HeroCanHireWin.NAME))
               {
                  PopUpCenter.removePopUp(HeroCanHireWin.NAME);
               }
               break;
            case NoticeConst.SC_PEAKEDNESS_HIRE_SETMESSAGE:
               break;
            case NoticeConst.TO_SELECT_HIRE_HERO_SLOTINDEX:
               this.curSlotIndex = int(curObj.slot);
               this.replaceNum = int(curObj.rpNum);
               break;
            case NoticeConst.TO_SELECT_HIRE_HERO_HID:
               this.curHid = int(curObj.sendid);
               sendNotification(NoticeConst.CS_PEAKEDNESS_HIRE_REPLACEHERO,{
                  "hid":this.curHid,
                  "slot":this.curSlotIndex,
                  "costType":curObj.type,
                  "costNum":curObj.num
               });
               break;
            case NoticeConst.TO_SET_MY_WORD_HIRE:
               curMsg = String(curObj);
               sendNotification(NoticeConst.CS_PEAKEDNESS_HIRE_SETMESSAGE,{
                  "slot":this.curSlotIndex,
                  "msg":curMsg
               });
               break;
            case NoticeConst.TO_OPEN_SLOTNUM_HIRE:
               curComp = curObj as MyHireHeroOneComp;
               ob = new Object();
               ob.slot = curComp.unOpenSlotIndex;
               ob.vip = curComp.openNeedVip;
               ob.gold = curComp.openNeedGold;
               if(curComp.openNeedVip > MainData.getInstance().userData.vip)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":StringUtil.substitute(Globalization.getString("hireHero.55"),curComp.openNeedVip),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  return;
               }
               if(curComp.openNeedGold > MainData.getInstance().userData.gold_num)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":StringUtil.substitute(Globalization.getString("hireHero.54"),curComp.openNeedGold),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  return;
               }
               txt = StringUtil.substitute(Globalization.getString("hireHero.53"),curComp.unOpenSlotIndex,curComp.openNeedGold);
               PopUpCenter.confirmWin(txt,function okFn():void
               {
                  sendNotification(NoticeConst.CS_PEAKEDNESS_HIRE_BUYNEWSLOT,ob);
               },null,0,true);
               break;
            case NoticeConst.TO_HIREHERO_REFRESH:
               this.curUnionComp = curObj as UnionHireOneComp;
               break;
            case NoticeConst.TO_RENTHERO_HIRE:
               if(this.curUnionComp.rentHeroHid == 0)
               {
                  sendNotification(NoticeConst.CS_PEAKEDNESS_HIRE_RENTHERO,curObj);
               }
               else
               {
                  if(this.curUnionComp.rentHeroHid == this.curUnionComp.selectHid)
                  {
                     AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("hireHero.51"),
                        "textFormat":TextFormatLib.format_0xFF0000_12px
                     });
                     return;
                  }
                  okFun = function():void
                  {
                     sendNotification(NoticeConst.CS_PEAKEDNESS_HIRE_RENTHERO,curObj);
                  };
                  PopUpCenter.confirmWin(Globalization.getString("hireHero.52"),okFun(),null,0,true);
               }
         }
      }
      
      override public function onRegister() : void
      {
         AppFacade.instance.registerProxy(new HireHeroProxy());
         AppFacade.instance.registerCommand(NoticeConst.CS_PEAKEDNESS_HIRE_BUYNEWSLOT,HireHeroCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_PEAKEDNESS_HIRE_SETMESSAGE,HireHeroCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_PEAKEDNESS_HIRE_REPLACEHERO,HireHeroCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_PEAKEDNESS_HIRE_RENTHERO,HireHeroCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_PEAKEDNESS_HIRE_GETUSERUPLOADINFO,HireHeroCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_PEAKEDNESS_HIRE_GETHEROREWARD,HireHeroCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_PEAKEDNESS_HIRE_GETHERODETAILINFO,HireHeroCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_PEAKEDNESS_HIRE_GETGUILDHEROINFO,HireHeroCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_PEEKNESS_RESETHERO,HireHeroCommand);
      }
      
      override public function onRemove() : void
      {
         AppFacade.instance.removeProxy(HireHeroProxy.NAME);
         AppFacade.instance.removeCommand(NoticeConst.CS_PEAKEDNESS_HIRE_BUYNEWSLOT);
         AppFacade.instance.removeCommand(NoticeConst.CS_PEAKEDNESS_HIRE_SETMESSAGE);
         AppFacade.instance.removeCommand(NoticeConst.CS_PEAKEDNESS_HIRE_REPLACEHERO);
         AppFacade.instance.removeCommand(NoticeConst.CS_PEAKEDNESS_HIRE_RENTHERO);
         AppFacade.instance.removeCommand(NoticeConst.CS_PEAKEDNESS_HIRE_GETUSERUPLOADINFO);
         AppFacade.instance.removeCommand(NoticeConst.CS_PEAKEDNESS_HIRE_GETHEROREWARD);
         AppFacade.instance.removeCommand(NoticeConst.CS_PEAKEDNESS_HIRE_GETHERODETAILINFO);
         AppFacade.instance.removeCommand(NoticeConst.CS_PEAKEDNESS_HIRE_GETGUILDHEROINFO);
         AppFacade.instance.removeCommand(NoticeConst.CS_PEEKNESS_RESETHERO);
      }
   }
}

