package game.modules.allblue
{
   import game.modules.allblue.constConfig.AllBlueFishConst;
   import game.modules.allblue.dataVO.SubordinateFishData;
   import game.modules.mainUI.data.NoticeInfoLib;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class AllBlueNoticeProxy extends Proxy
   {
      
      public static const NAME:String = "game.modules.allblue.AllBlueNoticeProxy";
      
      public var isShowing:Boolean = false;
      
      public var subordinateFishDataArr:Vector.<SubordinateFishData>;
      
      public function AllBlueNoticeProxy(param1:Object = null)
      {
         super(NAME,param1);
         this.subordinateFishDataArr = new Vector.<SubordinateFishData>();
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_SUBORDINATE_BREED_FISH,this.subordinateBreedBack);
      }
      
      private function setSubornidateFishData(param1:Array) : void
      {
         var outLen:int;
         var innerLen:int;
         var i:int;
         var sortBreedTime:Function;
         var subordinateInfo:Object = null;
         var fishInfo:Object = null;
         var fishOrderData:SubordinateFishData = null;
         var j:int = 0;
         var subornidateData:Array = param1;
         if(subornidateData == null || subornidateData.length == 0)
         {
            return;
         }
         this.subordinateFishDataArr.length = 0;
         outLen = int(subornidateData.length);
         innerLen = 0;
         i = 0;
         while(i < outLen)
         {
            subordinateInfo = subornidateData[i];
            innerLen = int(subordinateInfo.fishinfo.length);
            j = 0;
            while(j < innerLen)
            {
               fishInfo = subordinateInfo.fishinfo[j];
               if(fishInfo.beginTime > 0)
               {
                  fishOrderData = new SubordinateFishData();
                  fishOrderData.breedFishId = fishInfo.fishid;
                  fishOrderData.subordinateUid = subordinateInfo.uid;
                  fishOrderData.breedTime = fishInfo.beginTime;
                  fishOrderData.subordinateName = subordinateInfo.uname;
                  this.subordinateFishDataArr.push(fishOrderData);
               }
               j++;
            }
            i++;
         }
         if(this.subordinateFishDataArr.length > 0)
         {
            if(this.isShowing)
            {
               sortBreedTime = function(param1:SubordinateFishData, param2:SubordinateFishData):int
               {
                  if(param1.breedTime < param2.breedTime)
                  {
                     return 1;
                  }
                  if(param1.breedTime > param2.breedTime)
                  {
                     return -1;
                  }
                  return 0;
               };
               this.subordinateFishDataArr.sort(sortBreedTime);
               sendNotification(AllBlueFishConst.SHOW_NOTICE_FISH);
            }
            else
            {
               sendNotification(NoticeConst.NOTICE_INFOTIP,NoticeInfoLib.ALLBLUE_FISH);
            }
         }
      }
      
      public function getSubordianteFishList() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_SUBORDINATE_FISH_TOWNIN,this.getSubordianteFishBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_SUBORDINATE_FISH_TOWNIN,new SocketCallback(NetConst.RE_GET_SUBORDINATE_FISH_TOWNIN));
      }
      
      private function getSubordianteFishBack(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_SUBORDINATE_FISH_TOWNIN,this.getSubordianteFishBack);
         if(param1.data != "err")
         {
            this.setSubornidateFishData(param1.data as Array);
         }
      }
      
      private function subordinateBreedBack(param1:SocketDataEvent) : void
      {
         if(Boolean(param1.data.isfarm) && !this.isShowing)
         {
            sendNotification(NoticeConst.NOTICE_INFOTIP,NoticeInfoLib.ALLBLUE_FISH);
         }
      }
   }
}

