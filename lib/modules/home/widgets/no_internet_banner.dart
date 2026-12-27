import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:garibook_test_app/modules/home/providers/internet_connection_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class NoInternetBanner extends HookConsumerWidget {
  const NoInternetBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
   final connectionAsync = ref.watch(internetStatusStreamProvider);
   final previousStatus = useRef<ConnectionStatus?>(null);
   final showBackOnlineBanner = useState(false);


   useEffect((){
    final listener = ref.listenManual(internetStatusStreamProvider, ((previous, next) {
      if(next is AsyncData<ConnectionStatus>){
        final current = next.value;
        final previousValue = previousStatus.value;

        if(previousValue == ConnectionStatus.disconnected && current == ConnectionStatus.connected){
          showBackOnlineBanner.value = true;

          Future.delayed(const Duration(seconds: 3), (){
            showBackOnlineBanner.value = false;
          });
        }

        previousStatus.value = current;
      }
    }));
    return listener.close;
   }, []);

   if(connectionAsync.isLoading) return SizedBox.shrink();

   final status = connectionAsync.value;

   if(status == ConnectionStatus.disconnected){
    return Container(
      width: double.infinity,
      color: Colors.red,
      padding: EdgeInsets.all(14),
      child: Text('No Internet', style: TextStyle(color: Colors.white),),
    );
   }
   if(showBackOnlineBanner.value){
    return Container(
      width: double.infinity,
      color: Colors.green,
      padding: EdgeInsets.all(14),
      child: Text("Internet Connected", style: TextStyle(color: Colors.white),),
    );
   }
   return SizedBox.shrink();
  }
  
}