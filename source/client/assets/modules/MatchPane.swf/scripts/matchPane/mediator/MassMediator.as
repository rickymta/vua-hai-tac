package matchPane.mediator
{
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.serviceChallenge.ServiceChallengeState;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import matchPane.command.MassCommand;
   import matchPane.proxy.MassProxy;
   import matchPane.ui.ItemGain;
   import matchPane.ui.MatchMassWin;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class MassMediator extends PirateMediator
   {
      
      public static const NAME:String = "MassMediator";
      
      public function MassMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.getView().showHander = this.show;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_MATCHMASS];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_MATCHMASS:
               this.setData(_loc2_);
         }
      }
      
      public function setData(param1:Object) : void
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
         var obj:Object = null;
         var i:int = 0;
         var item:ItemGain = null;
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
            if(n.round > 2)
            {
               if(n.team == 2)
               {
                  if(n.round == 7)
                  {
                     arr2.push(n);
                  }
                  else if(n.round == 6)
                  {
                     arr3.push(n);
                  }
                  else if(n.round == 5)
                  {
                     arr4.push(n);
                  }
                  else if(n.round == 4)
                  {
                     arr5.push(n);
                  }
                  else if(n.round == 3)
                  {
                     arr6.push(n);
                  }
               }
               else if(n.round == 7)
               {
                  arr7.push(n);
               }
               else if(n.round == 6)
               {
                  arr8.push(n);
               }
               else if(n.round == 5)
               {
                  arr9.push(n);
               }
               else if(n.round == 4)
               {
                  arr10.push(n);
               }
               else
               {
                  arr11.push(n);
               }
            }
            else if(n.round > 1)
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
         for each(obj in arr2)
         {
            if(MainData.getInstance().userData.uid == obj.winer.uid)
            {
               times1++;
            }
         }
         if(arr2.length >= 1)
         {
            item = new ItemGain();
            item.y = 5;
            item.showData(arr2.slice(),times1);
            this.getView().sp.addChild(item);
            arr2.length = 1;
         }
         times2 = 0;
         for each(obj in arr3)
         {
            if(MainData.getInstance().userData.uid == obj.winer.uid)
            {
               times2++;
            }
         }
         if(arr3.length >= 1)
         {
            item = new ItemGain();
            item.y = 5 + item.height * arr2.length;
            item.showData(arr3.slice(),times2);
            this.getView().sp.addChild(item);
            arr3.length = 1;
         }
         times3 = 0;
         for each(obj in arr4)
         {
            if(MainData.getInstance().userData.uid == obj.winer.uid)
            {
               times3++;
            }
         }
         if(arr4.length >= 1)
         {
            item = new ItemGain();
            item.y = 5 + item.height * (arr2.length + arr3.length);
            item.showData(arr4.slice(),times3);
            this.getView().sp.addChild(item);
            arr4.length = 1;
         }
         times4 = 0;
         for each(obj in arr5)
         {
            if(MainData.getInstance().userData.uid == obj.winer.uid)
            {
               times4++;
            }
         }
         if(arr5.length >= 1)
         {
            item = new ItemGain();
            item.y = 5 + item.height * (arr2.length + arr3.length + arr4.length);
            item.showData(arr5.slice(),times4);
            this.getView().sp.addChild(item);
            arr5.length = 1;
         }
         times5 = 0;
         for each(obj in arr6)
         {
            if(MainData.getInstance().userData.uid == obj.winer.uid)
            {
               times5++;
            }
         }
         if(arr6.length >= 1)
         {
            item = new ItemGain();
            item.y = 5 + item.height * (arr2.length + arr3.length + arr4.length + arr5.length);
            item.showData(arr6.slice(),times5);
            this.getView().sp.addChild(item);
            arr6.length = 1;
         }
         arr.sortOn("replay",Array.NUMERIC);
         arr1.sortOn("replay",Array.NUMERIC);
         i = 0;
         while(i < arr.length)
         {
            item = new ItemGain();
            item.y = 5 + item.height * i + item.height * (arr2.length + arr3.length + arr4.length + arr5.length + arr6.length);
            item.setData(arr[arr.length - 1 - i],arr.length - i);
            this.getView().sp.addChild(item);
            i++;
         }
         times6 = 0;
         for each(obj in arr7)
         {
            if(MainData.getInstance().userData.uid == obj.winer.uid)
            {
               times6++;
            }
         }
         if(arr7.length >= 1)
         {
            item = new ItemGain();
            item.y = 5 + item.height * (arr2.length + arr3.length + arr4.length + arr5.length + arr6.length + arr.length);
            item.showData(arr7.slice(),times6);
            this.getView().sp.addChild(item);
            arr7.length = 1;
         }
         times7 = 0;
         for each(obj in arr8)
         {
            if(MainData.getInstance().userData.uid == obj.winer.uid)
            {
               times7++;
            }
         }
         if(arr8.length >= 1)
         {
            item = new ItemGain();
            item.y = 5 + item.height * (arr2.length + arr3.length + arr4.length + arr5.length + arr6.length + arr.length + arr7.length);
            item.showData(arr8.slice(),times7);
            this.getView().sp.addChild(item);
            arr8.length = 1;
         }
         times8 = 0;
         for each(obj in arr9)
         {
            if(MainData.getInstance().userData.uid == obj.winer.uid)
            {
               times8++;
            }
         }
         if(arr9.length >= 1)
         {
            item = new ItemGain();
            item.y = 5 + item.height * (arr2.length + arr3.length + arr4.length + arr5.length + arr6.length + arr.length + arr7.length + arr8.length);
            item.showData(arr9.slice(),times8);
            this.getView().sp.addChild(item);
            arr9.length = 1;
         }
         times9 = 0;
         for each(obj in arr10)
         {
            if(MainData.getInstance().userData.uid == obj.winer.uid)
            {
               times9++;
            }
         }
         if(arr10.length >= 1)
         {
            item = new ItemGain();
            item.y = 5 + item.height * (arr2.length + arr3.length + arr4.length + arr5.length + arr6.length + arr.length + arr7.length + arr8.length + arr9.length);
            item.showData(arr10.slice(),times9);
            this.getView().sp.addChild(item);
            arr10.length = 1;
         }
         times10 = 0;
         for each(obj in arr11)
         {
            if(MainData.getInstance().userData.uid == obj.winer.uid)
            {
               times10++;
            }
         }
         if(arr11.length >= 1)
         {
            item = new ItemGain();
            item.y = 5 + item.height * (arr2.length + arr3.length + arr4.length + arr5.length + arr6.length + arr.length + arr7.length + arr8.length + arr9.length + arr10.length);
            item.showData(arr11.slice(),times10);
            this.getView().sp.addChild(item);
            arr11.length = 1;
         }
         i = 0;
         while(i < arr1.length)
         {
            item = new ItemGain();
            item.y = 5 + item.height * i + item.height * (arr2.length + arr3.length + arr4.length + arr5.length + arr6.length + arr.length + arr7.length + arr8.length + arr9.length + arr10.length + arr11.length);
            item.setData(arr1[arr1.length - 1 - i],arr1.length - i);
            this.getView().sp.addChild(item);
            i++;
         }
         id = int(MainData.getInstance().serviceChallengeData.id);
         if(ServiceChallengeState.getCurWholeProgressState(id) == ServiceChallengeState.STATE_SELECT_INNER)
         {
            if(arr.length == 0 && arr1.length == 0)
            {
               xml = XmlManager.getXml("conquest").elements().(@id == id)[0];
               this.getView().desc.x = 175;
               this.getView().desc.text = StringUtil.substitute(Globalization.getString("matchRule.30"));
               this.getView().desc1.text = StringUtil.substitute(Globalization.getString("matchRule.9"),xml.@first_loseNum,xml.@prebattle_time / 60);
               this.getView().desc1.x = 135;
            }
            else
            {
               if(arr1.length != 0)
               {
                  xml = XmlManager.getXml("conquest").elements().(@id == id)[0];
                  this.getView().desc.text = StringUtil.substitute(Globalization.getString("matchRule.6"),Globalization.getString("matchRule.8"),arr1.length + arr7.length + arr8.length + arr9.length + arr10.length + arr11.length);
               }
               if(arr.length != 0)
               {
                  xml = XmlManager.getXml("conquest").elements().(@id == id)[0];
                  this.getView().desc.text = StringUtil.substitute(Globalization.getString("matchRule.6"),Globalization.getString("matchRule.7"),arr.length + arr2.length + arr3.length + arr4.length + arr5.length + arr6.length);
               }
               this.getView().desc.x = 175;
               this.getView().desc1.text = StringUtil.substitute(Globalization.getString("matchRule.9"),xml.@first_loseNum,xml.@prebattle_time / 60);
               this.getView().desc1.x = 135;
            }
         }
         else
         {
            this.getView().desc.visible = false;
            this.getView().desc1.y = 295;
            this.getView().desc1.text = Globalization.getString("matchRule.10");
            this.getView().desc1.x = 60;
         }
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new MassProxy());
         facade.registerCommand(NoticeConst.CS_MATCHMASS,MassCommand);
      }
      
      public function show(param1:Object) : void
      {
         sendNotification(NoticeConst.CS_MATCHMASS);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_MATCHMASS);
      }
      
      public function getView() : MatchMassWin
      {
         return this.viewComponent as MatchMassWin;
      }
   }
}

