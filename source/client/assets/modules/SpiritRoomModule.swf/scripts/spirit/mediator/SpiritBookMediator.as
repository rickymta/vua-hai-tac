package spirit.mediator
{
   import flash.utils.Dictionary;
   import game.data.PirateMediator;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.affix.AffixManager;
   import game.xmlParsers.affix.IAffix;
   import org.puremvc.as3.interfaces.INotification;
   import spirit.command.SpiritRoomCommand;
   import spirit.proxy.SpiritRoomProxy;
   import spirit.view.SpiritBookWin;
   import util.Globalization;
   
   public class SpiritBookMediator extends PirateMediator
   {
      
      public static const NAME:String = "SpiritBookMediator";
      
      private var selectedPetId:int;
      
      public function SpiritBookMediator(param1:Object = null)
      {
         super(NAME,param1);
         SpiritBookWin(param1).showHander = this.showHandler;
         SpiritBookWin(param1).closeHander = this.closeHandler;
      }
      
      private function showHandler(param1:Object) : void
      {
         sendNotification(NoticeConst.CS_GETSPIRIT_BOOKINFO);
      }
      
      override public function onRegister() : void
      {
         AppFacade.instance.registerCommand(NoticeConst.CS_GETSPIRIT_BOOKINFO,SpiritRoomCommand);
         AppFacade.instance.registerProxy(new SpiritRoomProxy());
      }
      
      override public function onRemove() : void
      {
         AppFacade.instance.removeProxy(SpiritRoomProxy.NAME);
         AppFacade.instance.removeCommand(NoticeConst.CS_GETSPIRIT_BOOKINFO);
      }
      
      private function closeHandler() : void
      {
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_GETSPIRIT_BOOKINFO,NoticeConst.TO_CHANGE_PRO_SPIRIT];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:Object = null;
         var _loc4_:Array = null;
         var _loc2_:SpiritRoomProxy = facade.retrieveProxy(SpiritRoomProxy.NAME) as SpiritRoomProxy;
         switch(param1.getName())
         {
            case NoticeConst.SC_GETSPIRIT_BOOKINFO:
               _loc3_ = param1.getBody();
               _loc4_ = this.praseObj(_loc3_);
               SpiritBookWin(viewComponent).bookGroup.setData(_loc4_);
               if(_loc4_.length > 0)
               {
                  this.propValueAdd(_loc4_[0]);
                  this.totalPropValueAdd(_loc4_);
               }
               break;
            case NoticeConst.TO_CHANGE_PRO_SPIRIT:
               this.propValueAdd(String(param1.getBody()));
         }
      }
      
      private function praseObj(param1:Object) : Array
      {
         var _loc3_:String = null;
         var _loc2_:Array = [];
         for(_loc3_ in param1.ids)
         {
            _loc2_.push(int(_loc3_));
         }
         return _loc2_;
      }
      
      private function propValueAdd(param1:String) : void
      {
         var curIdStr:String = null;
         var addIdValueArr:Array = null;
         var curXmlList:XMLList = null;
         var curAddArr:Array = null;
         var affix:IAffix = null;
         var str:String = null;
         var t:int = 0;
         var littArr:Array = null;
         var curId:String = param1;
         SpiritBookWin(viewComponent).curSpiritProLb.htmlText = "";
         curIdStr = curId;
         addIdValueArr = [];
         curXmlList = XmlManager.geniusXml.children().(@id == curIdStr);
         curAddArr = String(curXmlList.attribute("get_const_property")).split(",");
         str = "";
         t = 0;
         while(t < curAddArr.length)
         {
            littArr = String(curAddArr[t]).split("|");
            affix = AffixManager.creatAffix(littArr[0],Number(littArr[1]));
            if(t == 0)
            {
               str = affix.print() + "\n";
            }
            else
            {
               str += affix.print() + "\n";
            }
            t++;
         }
         if(str == "")
         {
            SpiritBookWin(viewComponent).curSpiritProLb.htmlText = Globalization.getString("spirit.22");
         }
         else
         {
            SpiritBookWin(viewComponent).curSpiritProLb.htmlText = str;
         }
      }
      
      private function totalPropValueAdd(param1:Array) : void
      {
         var str:String;
         var indexCount:int;
         var affix:IAffix = null;
         var p:String = null;
         var curId:String = null;
         var curXmlList:XMLList = null;
         var curAddArr:Array = null;
         var t:int = 0;
         var littArr:Array = null;
         var arr:Array = param1;
         var curIdArr:Array = arr;
         var curDic:Dictionary = new Dictionary();
         var addIdValueArr:Array = [];
         var m:int = 0;
         while(m < curIdArr.length)
         {
            curId = curIdArr[m];
            curXmlList = XmlManager.geniusXml.children().(@id == curId);
            curAddArr = String(curXmlList.attribute("get_const_property")).split(",");
            t = 0;
            while(t < curAddArr.length)
            {
               littArr = String(curAddArr[t]).split("|");
               if(curDic[littArr[0]])
               {
                  curDic[littArr[0]] += int(littArr[1]);
               }
               else
               {
                  curDic[littArr[0]] = int(littArr[1]);
               }
               t++;
            }
            m++;
         }
         str = "";
         indexCount = 0;
         for(p in curDic)
         {
            affix = AffixManager.creatAffix(int(p),Number(curDic[p]));
            if(indexCount == 0)
            {
               str = affix.print() + "\n";
            }
            else
            {
               str += affix.print() + "\n";
            }
            indexCount++;
         }
         if(str == "")
         {
            SpiritBookWin(viewComponent).totalSpiritProLb.htmlText = Globalization.getString("spirit.22");
         }
         else
         {
            SpiritBookWin(viewComponent).totalSpiritProLb.htmlText = str;
         }
      }
   }
}

