package matchPane.mediator
{
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.serviceChallenge.ServiceChallengeState;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import matchPane.command.MatchMyGainCommand;
   import matchPane.proxy.MatchMyGainProxy;
   import matchPane.ui.MatchMyGainWin;
   import matchPane.ui.OutItemSprite;
   import mmo.Config;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class MatchMyGainMediator extends PirateMediator
   {
      
      public static const NAME:String = "MatchMyGainMediator";
      
      public function MatchMyGainMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.getView().showHander = this.accData;
      }
      
      public function accData(param1:Object) : void
      {
         sendNotification(NoticeConst.CS_MATCHMYGAINS);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_MATCHMYGAINS];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_MATCHMYGAINS:
               this.showData(_loc2_);
         }
      }
      
      public function showData(param1:Object) : void
      {
         var arr:Array;
         var arr1:Array;
         var arr2:Array;
         var arr3:Array;
         var arr4:Array;
         var arr5:Array;
         var arr6:Array;
         var arr7:Array;
         var arr8:Array;
         var arr9:Array;
         var arr10:Array;
         var arr11:Array;
         var times2:int;
         var times3:int;
         var times4:int;
         var times5:int;
         var times6:int;
         var times7:int;
         var times8:int;
         var times9:int;
         var times10:int;
         var id:int = 0;
         var n:Object = null;
         var times1:int = 0;
         var serverID:int = 0;
         var obj:Object = null;
         var i:int = 0;
         var item:OutItemSprite = null;
         var xml:XML = null;
         var data:Object = param1;
         while(this.getView().sp.numChildren > 0)
         {
            this.getView().sp.removeChildAt(0);
         }
         arr = [];
         arr1 = [];
         arr2 = [];
         arr3 = [];
         arr4 = [];
         arr5 = [];
         arr6 = [];
         arr7 = [];
         arr8 = [];
         arr9 = [];
         arr10 = [];
         arr11 = [];
         for each(n in data)
         {
            if(n.round > 9)
            {
               if(n.team == 2)
               {
                  if(n.round == 14)
                  {
                     arr2.push(n);
                  }
                  else if(n.round == 13)
                  {
                     arr3.push(n);
                  }
                  else if(n.round == 12)
                  {
                     arr4.push(n);
                  }
                  else if(n.round == 11)
                  {
                     arr5.push(n);
                  }
                  else if(n.round == 10)
                  {
                     arr6.push(n);
                  }
               }
               else if(n.round == 14)
               {
                  arr7.push(n);
               }
               else if(n.round == 13)
               {
                  arr8.push(n);
               }
               else if(n.round == 12)
               {
                  arr9.push(n);
               }
               else if(n.round == 11)
               {
                  arr10.push(n);
               }
               else
               {
                  arr11.push(n);
               }
            }
            else if(n.round > 8)
            {
               if(n.team == 2)
               {
                  arr.push(n);
               }
               else
               {
                  arr1.push(n);
               }
            }
         }
         times1 = 0;
         serverID = int(Config.serverID.replace("game",""));
         for each(obj in arr2)
         {
            if(MainData.getInstance().userData.uid == obj.winer.uid && serverID == int(obj.winer.server_id))
            {
               times1++;
            }
         }
         if(arr2.length > 0)
         {
            item = new OutItemSprite();
            item.y = 10;
            item.showData(arr2.slice(),times1);
            this.getView().sp.addChild(item);
            arr2.length = 1;
         }
         times2 = 0;
         for each(obj in arr3)
         {
            if(MainData.getInstance().userData.uid == obj.winer.uid && serverID == int(obj.winer.server_id))
            {
               times2++;
            }
         }
         if(arr3.length > 0)
         {
            item = new OutItemSprite();
            item.y = 10 + item.height * arr2.length;
            item.showData(arr3.slice(),times2);
            this.getView().sp.addChild(item);
            arr3.length = 1;
         }
         times3 = 0;
         for each(obj in arr4)
         {
            if(MainData.getInstance().userData.uid == obj.winer.uid && serverID == int(obj.winer.server_id))
            {
               times3++;
            }
         }
         if(arr4.length > 0)
         {
            item = new OutItemSprite();
            item.y = 10 + item.height * (arr2.length + arr3.length);
            item.showData(arr4.slice(),times3);
            this.getView().sp.addChild(item);
            arr4.length = 1;
         }
         times4 = 0;
         for each(obj in arr5)
         {
            if(MainData.getInstance().userData.uid == obj.winer.uid && serverID == int(obj.winer.server_id))
            {
               times4++;
            }
         }
         if(arr5.length > 0)
         {
            item = new OutItemSprite();
            item.y = 10 + item.height * (arr2.length + arr3.length + arr4.length);
            item.showData(arr5.slice(),times4);
            this.getView().sp.addChild(item);
            arr5.length = 1;
         }
         times5 = 0;
         for each(obj in arr6)
         {
            if(MainData.getInstance().userData.uid == obj.winer.uid && serverID == int(obj.winer.server_id))
            {
               times5++;
            }
         }
         if(arr6.length > 0)
         {
            item = new OutItemSprite();
            item.y = 10 + item.height * (arr2.length + arr3.length + arr4.length + arr5.length);
            item.showData(arr6.slice(),times5);
            this.getView().sp.addChild(item);
            arr6.length = 1;
         }
         arr = arr.sort(this.sortFun);
         arr1 = arr1.sort(this.sortFun);
         i = 0;
         while(i < arr.length)
         {
            item = new OutItemSprite();
            item.y = 10 + item.height * i + item.height * (arr2.length + arr3.length + arr4.length + arr5.length + arr6.length);
            item.setData(arr[arr.length - 1 - i],arr.length - i);
            this.getView().sp.addChild(item);
            i++;
         }
         times6 = 0;
         for each(obj in arr7)
         {
            if(MainData.getInstance().userData.uid == obj.winer.uid && serverID == int(obj.winer.server_id))
            {
               times6++;
            }
         }
         if(arr7.length > 0)
         {
            item = new OutItemSprite();
            item.y = 10 + item.height * (arr2.length + arr3.length + arr4.length + arr5.length + arr6.length + arr.length);
            item.showData(arr7.slice(),times6);
            this.getView().sp.addChild(item);
            arr7.length = 1;
         }
         times7 = 0;
         for each(obj in arr8)
         {
            if(MainData.getInstance().userData.uid == obj.winer.uid && serverID == int(obj.winer.server_id))
            {
               times7++;
            }
         }
         if(arr8.length > 0)
         {
            item = new OutItemSprite();
            item.y = 10 + item.height * (arr2.length + arr3.length + arr4.length + arr5.length + arr6.length + arr.length + arr7.length);
            item.showData(arr8.slice(),times7);
            this.getView().sp.addChild(item);
            arr8.length = 1;
         }
         times8 = 0;
         for each(obj in arr9)
         {
            if(MainData.getInstance().userData.uid == obj.winer.uid && serverID == int(obj.winer.server_id))
            {
               times8++;
            }
         }
         if(arr9.length > 0)
         {
            item = new OutItemSprite();
            item.y = 10 + item.height * (arr2.length + arr3.length + arr4.length + arr5.length + arr6.length + arr.length + arr7.length + arr8.length);
            item.showData(arr9.slice(),times8);
            this.getView().sp.addChild(item);
            arr9.length = 1;
         }
         times9 = 0;
         for each(obj in arr10)
         {
            if(MainData.getInstance().userData.uid == obj.winer.uid && serverID == int(obj.winer.server_id))
            {
               times9++;
            }
         }
         if(arr10.length > 0)
         {
            item = new OutItemSprite();
            item.y = 10 + item.height * (arr2.length + arr3.length + arr4.length + arr5.length + arr6.length + arr.length + arr7.length + arr8.length + arr9.length);
            item.showData(arr10.slice(),times9);
            this.getView().sp.addChild(item);
            arr10.length = 1;
         }
         times10 = 0;
         for each(obj in arr11)
         {
            if(MainData.getInstance().userData.uid == obj.winer.uid && serverID == int(obj.winer.server_id))
            {
               times10++;
            }
         }
         if(arr11.length > 0)
         {
            item = new OutItemSprite();
            item.y = 10 + item.height * (arr2.length + arr3.length + arr4.length + arr5.length + arr6.length + arr.length + arr7.length + arr8.length + arr9.length + arr10.length);
            item.showData(arr11.slice(),times10);
            this.getView().sp.addChild(item);
            arr11.length = 1;
         }
         i = 0;
         while(i < arr1.length)
         {
            item = new OutItemSprite();
            item.y = 10 + item.height * i + item.height * (arr2.length + arr3.length + arr4.length + arr5.length + arr6.length + arr.length + arr7.length + arr8.length + arr9.length + arr10.length + arr11.length);
            item.setData(arr1[arr1.length - 1 - i],arr1.length - i);
            this.getView().sp.addChild(item);
            i++;
         }
         id = int(MainData.getInstance().serviceChallengeData.id);
         if(ServiceChallengeState.getCurWholeProgressState(id) == ServiceChallengeState.STATE_STRIDE_SELECT)
         {
            if(arr.length == 0 && arr1.length == 0)
            {
               xml = XmlManager.getXml("conquest").elements().(@id == id)[0];
               this.getView().outDesc.x = 190;
               this.getView().outDesc.text = StringUtil.substitute(Globalization.getString("matchRule.30"));
               this.getView().outDesc1.text = StringUtil.substitute(Globalization.getString("matchRule.9"),xml.@last_loseNum,xml.@prebattle_time / 60);
            }
            else
            {
               if(arr1.length != 0)
               {
                  xml = XmlManager.getXml("conquest").elements().(@id == id)[0];
                  this.getView().outDesc.text = StringUtil.substitute(Globalization.getString("matchRule.6"),Globalization.getString("matchRule.8"),arr1.length + arr7.length + arr8.length + arr9.length + arr10.length + arr11.length);
               }
               if(arr.length != 0)
               {
                  xml = XmlManager.getXml("conquest").elements().(@id == id)[0];
                  this.getView().outDesc.text = StringUtil.substitute(Globalization.getString("matchRule.6"),Globalization.getString("matchRule.7"),arr.length + arr2.length + arr3.length + arr4.length + arr5.length + arr6.length);
               }
               this.getView().outDesc.x = 190;
               this.getView().outDesc1.text = StringUtil.substitute(Globalization.getString("matchRule.9"),xml.@last_loseNum,xml.@prebattle_time / 60);
            }
         }
         else
         {
            this.getView().outDesc.visible = false;
            this.getView().outDesc1.text = Globalization.getString("matchRule.10");
            this.getView().outDesc1.y = 295;
            this.getView().outDesc1.x = 57;
         }
      }
      
      private function sortFun(param1:Object, param2:Object) : Number
      {
         var _loc3_:int = int(param1.replay.substr(4));
         var _loc4_:int = int(param2.replay.substr(4));
         if(_loc3_ > _loc4_)
         {
            return 1;
         }
         if(_loc3_ == _loc4_)
         {
            return 0;
         }
         return -1;
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new MatchMyGainProxy());
         facade.registerCommand(NoticeConst.CS_MATCHMYGAINS,MatchMyGainCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_MATCHMYGAINS);
      }
      
      public function getView() : MatchMyGainWin
      {
         return this.viewComponent as MatchMyGainWin;
      }
   }
}

